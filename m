From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: fix build in darwin sandbox
Date: Fri, 23 Oct 2026 08:26:43 +0000
Message-ID: <576185.c6360761621@nixpkgs.nixlore.dev>
In-Reply-To: <576185@nixpkgs.nixlore.dev>
References: <576185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576185#issuecomment-6360761621
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference between this and #576494 is essentially that here, we do it in `preBuild` and there in `buildAttrs`.

According to @sarahec 's comment, preBuild seems to be the option that should work better.

A little background about bazel builds: the files in `$bazelOut/external/...` will only show up once bazel has unpacked all the vendored sources, which should be available after the fixed derivation of the dependencies are unpacked (as they capture the result of a `bazel fetch` essentially). So whenever that is available, the rewrite would work.

I am not sure if we can do that already at the time we build the build attributes derivation. In that case, maybe putting it in the `fetchAttrs` would be good ?
