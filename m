From: "ranidspace" <ranidspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ryubing: general refactor and fixes
Date: Thu, 04 Jun 2026 18:00:19 +0000
Message-ID: <527708.c4624820333@nixpkgs.nixlore.dev>
In-Reply-To: <527708@nixpkgs.nixlore.dev>
References: <527708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527708#issuecomment-4624820333
X-GitHub-Login: ranidspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good :) Small suggestions.
> 
> Is there anywhere we can check for the matching ffmpeg version? It might be handy to have a prebuild check that can fail if they moved to v7 so we know to bump it ourselves. Thoughts?

It would be good, but I'm not sure how, the only way I can see that we can check is in [this file which lists the min and max version of the libavcodec and avutil](https://git.ryujinx.app/projects/Ryubing/src/branch/master/src/Ryujinx.Graphics.Nvdec.FFmpeg/Native/FFmpegApi.cs), which I checked manually and it matches with `ffmpeg_6` on both Linux and Darwin.

There's also the `Ryujinx.Graphics.Nvdec.Dependencies` library which just vendors those files in. I don't think there's any built in tests for ffmpeg support. Do you have any ideas?
