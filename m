From: "nil-vr" <nil-vr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Tue, 21 Jul 2026 05:04:20 +0000
Message-ID: <459868.c5030346577@nixpkgs.nixlore.dev>
In-Reply-To: <459868@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#issuecomment-5030346577
X-GitHub-Login: nil-vr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if it's broken in this PR or if it's because I upgraded my copy to 1.1.0.9HF5 and things are different there, but I ran into problems trying to run the application.

I needed to add Baballonia.IPCameraCapture Baballonia.LibV4L2Capture Baballonia.OpenCVCapture Baballonia.SerialCameraCapture Baballonia.VFTCapture to `projectFile` and move the DLLs into `$out/lib/baballonia/Modules` to have any modules.

I needed to rename "libOpenCvExtern.so" to "OpenCvExtern.so" and add `gst_all_1.gstreamer gst_all_1.gst-plugins-base glib libv4l` to `runtimeDeps` to stop the providers immediately throwing exceptions about missing libraries.

I needed to add `--set GST_PLUGIN_SYSTEM_PATH_1_0 ...` to `makeWrapperArgs` to tell gstreamer where to find `gst_all_1.plugins-base gst_all_1.plugins-good`.

But I still get "Maybe the camera is opened somewhere else?" The `GST_DEBUG` logs say that gstreamer is being told to play `file:///dev/video2` using `uridecodebin` instead of `v4l2src`. That doesn't seem like it should work. Is 1.1.0.9HF5 expected to work on Linux?
