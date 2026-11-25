From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linphonePackages.mediastreamer2: bump ffmpeg_4 -> ffmpeg
Date: Wed, 25 Nov 2026 10:58:37 +0000
Message-ID: <592787.c7160422230@nixpkgs.nixlore.dev>
In-Reply-To: <592787@nixpkgs.nixlore.dev>
References: <592787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592787#issuecomment-7160422230
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I've built it with the test suite enabled on master and this PR and both had the same results. Its only FFmpeg codec test (MPEG-4) needs an encoder, which isn't built without `ENABLE_NON_FREE_FEATURES`, so the suite never reaches the FFmpeg decoders. That's why I did H.263 and MPEG-4 stream tests with mediastream, plus checked that a linphone-daemon video call (VP8) still works, using master and this PR builds.

The two fetched patches are the ones OpenMandriva ships, and they build mediastreamer2 against FFmpeg 9 with them. The vendored patch was made by myself with AI assistance to fix two bugs I found in that port of videodec.c while doing the stream tests: a crash on the first decoded frame, and the MPEG-4 config from the SDP being ignored. Regular Linphone users wouldn't hit those bugs, because without the encoders Linphone never offers MPEG-4 or H.263, so it doesn't use those decoders. Overall this is a low-risk port for Linphone users because we never turn on `ENABLE_NON_FREE_FEATURES`. 

We could skip the vendored patch if we want to ship the same as OpenMandriva, or send it to OpenMandriva, since they track FFmpeg releases. I included it for correctness: without it those decoders crash, and with it the stream tests give the same results with ffmpeg_4 and ffmpeg.

I'd still wait for the maintainers to test actual usage with their setup, since they know how it normally behaves.
