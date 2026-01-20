From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipu6, icamerasrc: update packages, fix platform-specific hal
Date: Tue, 20 Jan 2026 13:21:34 +0000
Message-ID: <481796.c3772865326@nixpkgs.nixlore.dev>
In-Reply-To: <481796@nixpkgs.nixlore.dev>
References: <481796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481796#issuecomment-3772865326
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On X1Y7 in Firefox, joining a call I see my webcam image in the preview, but as soon as I accept and it wants to use the image for real:

```
kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Multiple packet header errors detected
kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Payload checksum (CRC) error
kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Inter-frame long packet discarded
kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Single packet header error corrected
kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Multiple packet header errors detected
kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Payload checksum (CRC) error
kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Incomplete long packet detected
kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Frame sync error
kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Inter-frame short packet discarded
kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Inter-frame long packet discarded
v4l2-relayd-ipu6-start[2374]: [01-20 14:18:01.899] CamHAL[INF] aiqb file name OV2740_CJFLE23_ADL.aiqb
v4l2-relayd-ipu6-start[2374]: [01-20 14:18:01.900] CamHAL[INF] aiqb file name OV2740_CJFLE23_ADL.aiqb
v4l2-relayd-ipu6-start[2374]: [01-20 14:18:01.902] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
v4l2-relayd-ipu6-start[2374]: [01-20 14:18:01.903] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
v4l2-relayd-ipu6-start[2374]: [01-20 14:18:01.904] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
v4l2-relayd-ipu6-start[2374]: [01-20 14:18:01.904] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
v4l2-relayd-ipu6-start[2374]: [01-20 14:18:01.904] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
v4l2-relayd-ipu6-start[2374]: [01-20 14:18:01.904] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
v4l2-relayd-ipu6-start[2374]: [01-20 14:18:01.904] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
v4l2-relayd-ipu6-start[2374]: [01-20 14:18:01.904] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
v4l2-relayd-ipu6-start[2374]: [01-20 14:18:03.332] CamHAL[WAR] Failed to open file /run/camera/ov2740-uf_VIDEO.aiqd, error No such file or directory
v4l2-relayd-ipu6-post-stop[12036]: /dev/video33: Device or resource busy
systemd[1]: v4l2-relayd-ipu6.service: Control process exited, code=exited, status=16/n/a
systemd[1]: v4l2-relayd-ipu6.service: Failed with result 'exit-code'.
systemd[1]: v4l2-relayd-ipu6.service: Consumed 1.070s CPU time, 227.3M memory peak, 91.6M read from disk.
systemd[1]: v4l2-relayd-ipu6.service: Scheduled restart job, restart counter is at 1.
systemd[1]: Starting Streaming relay for v4l2loopback using GStreamer...
systemd[1]: Started Streaming relay for v4l2loopback using GStreamer.
```

Wondering what's up with that missing file? I think the `Device or resource busy` is the issue I'm running into.

Also still seeing tens of ipu6 cameras and one Dummy video device (0x000000).
