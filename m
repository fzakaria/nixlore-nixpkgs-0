From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.video: Fix build & install
Date: Thu, 13 Nov 2025 16:22:59 +0000
Message-ID: <458729.c3528603783@nixpkgs.nixlore.dev>
In-Reply-To: <458729@nixpkgs.nixlore.dev>
References: <458729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458729#issuecomment-3528603783
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eeedean Honestly, I have no idea. I do not have an aarch64-darwin machine to test this with (only x86-darwin next to me and that is a potato).

Looking at the log, it looks like there is a discrepancy in ffmpeg versions than anything platform-specific. (Again, I am not a Darwin expert.)

```
�[1m./cap_ffmpeg_impl_ov.hpp:1505:12: �[0m�[0;1;31merror: �[0m�[1muse of undeclared identifier 'av_stream_get_side_data'�[0m

1505 |     data = av_stream_get_side_data(video_st, AV_PKT_DATA_DISPLAYMATRIX, NULL);�[0m

| �[0;1;32m           ^~~~~~~~~~~~~~~~~~~~~~~
```

This error does not look to have any x86-isms or Linux-isms in it, since this is only about AV streams (which is not platform-specific to my knowledge). Perhaps there is something to investigate here, since ffmpeg *should* work on aarch64-darwin. But without access to such a machine, I cannot investigate.
