From: "fabiobittner" <fabiobittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/v4l2-relayd: fix buffer starvation and restart rate limiting
Date: Sun, 27 Sep 2026 15:58:08 +0000
Message-ID: <567542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567542
X-GitHub-Login: fabiobittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Switching on `hardware.ipu6` gives a camera that flickers off and on every few seconds, and that can then drop out entirely until the unit is reset by hand. Two things in the generated `v4l2-relayd-<instance>` unit cause this.

The loopback device is created without a buffer count, so it gets v4l2loopback's default of 2. That's not enough for GStreamer to keep writing while a consumer holds one, and the sink eventually gives up:
```
v4l2bufferpool <v4l2sink:pool0:sink> failed to allocate buffer
basesrc <appsrc> error: Internal data stream error.
V4L2_RELAYD output_pipeline_bus_call: Internal data stream error.
```
The relay exits, systemd restarts it, and the sensor powers off and on again — camera indicator light and all. With the camera in use this repeated every 2-13 seconds for me. The first commit adds a `bufferCount` option defaulting to 8 and passes it to `v4l2loopback-ctl add`.

The second problem is that the unit keeps systemd's default start rate limit. But `v4l2-relayd` is built to exit when its last consumer disconnects and to be brought back by `Restart=always`, so restarts are routine. Five of them in ten seconds is easy to reach, and then:
```
v4l2-relayd-ipu6.service: Start request repeated too quickly.
v4l2-relayd-ipu6.service: Failed with result 'start-limit-hit'.
```
Now the camera is gone until somebody runs `systemctl reset-failed`, and under `hardware.ipu6` it's gone for every application, because the module also disables the raw nodes in WirePlumber. Nothing in the symptom points at systemd — apps just report no camera. On a convertible, tilting the screen was enough to set it off. The second commit drops the rate limit and sets `RestartSec=1s`.

NixOS/nixos-hardware#2057 adds an X1 Yoga Gen 8 profile for the MIPI camera variant and is worth reviewing alongside this.

###### Things done

Tested on a ThinkPad X1 Yoga Gen 8 (i7-1355U, OV2740 sensor, `platform = "ipu6ep"`), kernel 6.18.52, v4l2loopback 0.15.4, v4l2-relayd 0.1.5. With eight buffers an active relay runs for minutes where it used to die within seconds — 30 fps, no dropped frames, about 9% of one core, no restarts. With the rate limit gone, a burst of restarts no longer kills the camera for good.

Both code paths were checked: the plain instance ends up with `add -x 1 -b 8 -n "Example card"`, the ipu6 override with `--exclusive-caps=1 --buffers 8 50`.

Two caveats. I only know that 2 is too few and 8 works, on one machine, so the default is worth a second opinion. And `hardware.ipu6` has no `meta.maintainers`, so I'm not sure who should look at that half.

There's one more symptom I did not touch, `buffer N was not queued, this indicate a driver bug` at roughly 30/s, which looks like the v4l2loopback DQBUF behaviour in v4l2loopback/v4l2loopback#656 rather than anything here. It doesn't break the pipeline.

cc @betaboon

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567542
base-commit: 695f567923545bd21b07cb11a8f433771b2bc5d6
