From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipu6, icamerasrc: update packages, fix platform-specific hal
Date: Tue, 20 Jan 2026 15:01:50 +0000
Message-ID: <481796.c3773320446@nixpkgs.nixlore.dev>
In-Reply-To: <481796@nixpkgs.nixlore.dev>
References: <481796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481796#issuecomment-3773320446
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That wireplumber snippet made all the difference, thanks!

I also tried switching over to pipewire, so I dropped the snippet and enabled `media.webrtc.camera.allow-pipewire` and I only saw two cameras at that point: ov2740 (greenish tint) and Intel MIPI Camera (V4L2).

The Intel MIPI Camera did not work over pipewire:

```
pipewire[3452]: pw.context: params Spa:Enum:ParamId:EnumFormat: 0:0 Invalid argument (input format (no more input formats))
pipewire[3452]: pw.context: Object: size 128, type Spa:Pod:Object:Param:Format (262147), id Spa:Enum:ParamId:EnumFormat (3)
pipewire[3452]: pw.context:   Prop: key Spa:Pod:Object:Param:Format:mediaType (1), flags 00000000
pipewire[3452]: pw.context:     Id 2        (Spa:Enum:MediaType:video)
pipewire[3452]: pw.context:   Prop: key Spa:Pod:Object:Param:Format:mediaSubtype (2), flags 00000000
pipewire[3452]: pw.context:     Id 1        (Spa:Enum:MediaSubtype:raw)
pipewire[3452]: pw.context:   Prop: key Spa:Pod:Object:Param:Format:Video:format (131073), flags 00000000
pipewire[3452]: pw.context:     Id 4        (Spa:Enum:VideoFormat:YUY2)
pipewire[3452]: pw.context:   Prop: key Spa:Pod:Object:Param:Format:Video:size (131075), flags 00000000
pipewire[3452]: pw.context:     Rectangle 1280x720
pipewire[3452]: pw.context:   Prop: key Spa:Pod:Object:Param:Format:Video:framerate (131076), flags 00000000
pipewire[3452]: pw.context:     Fraction 30/1
pipewire[3452]: pw.context: params Spa:Enum:ParamId:EnumFormat: 1:0 Invalid argument (output format (no more input formats))
pipewire[3452]: pw.link: (122.0.0 -> 129.0.0) negotiating -> error (no more input formats) (configure-configure)
```

Looks like a format mismatch. Over the v4l2 interface the camera only seems to provide MJPEG but Pipewire tries YUY2 instead.

```
❯ v4l2-ctl --list-formats-ext
ioctl: VIDIOC_ENUM_FMT
	Type: Video Capture

	[0]: 'MJPG' (Motion-JPEG, compressed)
		Size: Discrete 1280x720
			Interval: Discrete 0.033s (30.000 fps)
```

Which is weird, since v4l2-relayd should provide YUY2:

```
/nix/store/58qfs5fxnak0z9nil7cdly9rxbxpvypr-v4l2-relayd-0.1.5/bin/v4l2-relayd -i icamerasrc -o "appsrc name=appsrc caps=video/x-raw,format=NV12,width=1280,height=720,framerate=30/1 ! videoconvert ! video/x-raw,format=YUY2 ! queue ! v4l2sink name=v4l2sink device=/dev/video35"
