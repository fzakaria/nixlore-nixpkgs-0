From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mat2: pin ffmpeg_8
Date: Thu, 13 Aug 2026 19:24:17 +0000
Message-ID: <552289.c5285380927@nixpkgs.nixlore.dev>
In-Reply-To: <552289@nixpkgs.nixlore.dev>
References: <552289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552289#issuecomment-5285380927
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have looked at bit more into this, the only thing which makes test fail is the expected [`TimeScale`](https://github.com/jvoisin/mat2/blob/main/tests/test_libmat2.py#L604) value when testing mp4. It expect `1000` but gets `720000` with `ffmpeg_9`.

> I think the metadata cleaning inside the library needs updating.

I think so too. I did some test with `mat2` built against `ffmpeg_8` and `ffmpeg_9`. Reading the metadata of mp4 videos is working as expected, both return the same data. When cleaning the same videos and checking their metadata again, the `TimeScale` value remains unchanged when using `ffmpeg_8` (1000 in my case), but is completely different with `ffmpeg_9` (4410000, still with the same video).

I think it's safer to pin `ffmpeg_8` for now.
