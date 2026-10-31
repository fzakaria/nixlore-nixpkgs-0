From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk,-notification,-ui}: modernize
Date: Sat, 31 Oct 2026 18:54:29 +0000
Message-ID: <580322.c6547726239@nixpkgs.nixlore.dev>
In-Reply-To: <580322@nixpkgs.nixlore.dev>
References: <580322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580322#issuecomment-6547726239
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> okay something I missed on my first review, it seems like, at least on my system, it defaults to cpu encoding rather than my GPU
> 
> ```
> gsr warning: gsr_get_supported_video_codecs_nvenc: your nvidia driver only supports nvenc api version 13.0 but the FFmpeg version on your system requires nvenc api version 13.1. You can workaround this problem by using an older version of FFmpeg or by using the flatpak or AppImage version of GPU Screen Recorder or by compiling GPU Screen Recorder from source with the -Dffmpeg_static=true meson option.
> ```

I'm guessing you need newer Nvidia drivers. We might need to patch this: https://git.dec05eba.com/gpu-screen-recorder/tree/src/codec_query/nvenc.c#n226 Does it happen on the current nixos-unstable package? Just to rule out any of these changes are doing it.
