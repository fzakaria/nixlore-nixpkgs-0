From: "Ch1keen" <Ch1keen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: fix build
Date: Sat, 16 May 2026 20:02:04 +0000
Message-ID: <520925.c4467960983@nixpkgs.nixlore.dev>
In-Reply-To: <520925@nixpkgs.nixlore.dev>
References: <520925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520925#issuecomment-4467960983
X-GitHub-Login: Ch1keen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your kind review and creating a PR.

There are some points that I want to share.

1. There were binaries other than `ronin`, other programs starts with `ronin-` like `ronin-fuzzer`, and binaries as a result of dependency building like `yasm` when I wrote this package. The `postBuild` hook is to clean up programs that we don't need, or may cause collision.

2. No, I didn't have intention to remove program starts with shebang(`#!`). It was intended to remove other binaries which name starts with `ronin`.

3. The issue is happened because there is only `ronin` program in `$out` directory, the directory that stores build results. I can't figure out why there are no `ronin-fuzzer` and other dependencies. Since there is only `ronin` binary, `rm` command at `postBuild` hook takes 0 parameters and raises the error.

So, I agree with that we can just put an `-f` option, as @herbetom suggested. We can discuss about radically remove the 'postBuild' hook for future.
