From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: update ffmpeg from 4 to 7
Date: Sun, 16 Aug 2026 19:37:34 +0000
Message-ID: <552655.c5309299687@nixpkgs.nixlore.dev>
In-Reply-To: <552655@nixpkgs.nixlore.dev>
References: <552655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552655#issuecomment-5309299687
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, so Spotify probes via `dlopen` for the different versions and picks the first one available. 
Probably to retain compatability with multiple ffmpeg versions.

The strings command shows this nicely:
```
libavcodec-ffmpeg.so.56
libavcodec-ffmpeg.so.57
libavcodec-ffmpeg.so.58
libavcodec.so.54
libavcodec.so.56
libavcodec.so.57
libavcodec.so.58
libavcodec.so.60
libavcodec.so.61
libavformat-ffmpeg.so.56
libavformat-ffmpeg.so.57
libavformat-ffmpeg.so.58
libavformat.so.54
libavformat.so.56
libavformat.so.57
libavformat.so.58
libavformat.so.60
libavformat.so.61
```

I also want to note that I verified if everything is working correctly and it does :)

Related:
https://bugs.gentoo.org/952788
