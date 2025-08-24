From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacious: darwin support
Date: Sun, 24 Aug 2025 20:55:18 +0000
Message-ID: <436418.c3218371563@nixpkgs.nixlore.dev>
In-Reply-To: <436418@nixpkgs.nixlore.dev>
References: <436418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436418#issuecomment-3218371563
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds now on `aarch64-darwin`, but when I run it I get:

```
$ audacious 
ERROR ../src/audacious/main.cc:234 [do_remote]: D-Bus error: Cannot spawn a message bus without a machine-id: Unable to load /nix/store/vv21iwxv6g36cb14qizg1i4kcqb46nmn-glib-2.84.3/var/lib/dbus/machine-id or /etc/machine-id: Failed to open file “/nix/store/vv21iwxv6g36cb14qizg1i4kcqb46nmn-glib-2.84.3/var/lib/dbus/machine-id”: No such file or directory
ERROR ../src/pulse/pulse_audio.cc:448 [create_context]: pa_context_connect() failed: Connection refused
WARNING ../src/libaudcore/plugin-init.cc:110 [start_plugin]: PulseAudio Output failed to start.
WARNING ../src/coreaudio/coreaudio.cc:270 [set_device_samplerate]: Preparing the "MacBook Air Speakers" for bit perfect output (this can take a moment)
2025-08-24 22:55:03.217 .audacious-wrapped[56987:1555563] Using audio device 70 "MacBook Air Speakers", 4 sample rates in 4 range(s); [44100,96000] (
    44100,
    48000,
    88200,
    96000
); current sample rate 44100Hz
ERROR ../src/mpris2/plugin.cc:400 [init]: Cannot spawn a message bus without a machine-id: Unable to load /nix/store/vv21iwxv6g36cb14qizg1i4kcqb46nmn-glib-2.84.3/var/lib/dbus/machine-id or /etc/machine-id: Failed to open file “/nix/store/vv21iwxv6g36cb14qizg1i4kcqb46nmn-glib-2.84.3/var/lib/dbus/machine-id”: No such file or directory
WARNING ../src/libaudcore/plugin-init.cc:110 [start_plugin]: MPRIS 2 Server failed to start.
Assertion failed: (mainloop_type_set), function aud_get_mainloop_type, file ../src/libaudcore/runtime.cc, line 92.
Abort trap: 6              audacious
```
