From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] galene-stt: init at 0.4; nixos/galene-stt: init
Date: Tue, 10 Nov 2026 15:43:41 +0000
Message-ID: <583596.rc4526993229@nixpkgs.nixlore.dev>
In-Reply-To: <583596.rc4526610152@nixpkgs.nixlore.dev>
References: <583596@nixpkgs.nixlore.dev> <583596.rc4526610152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583596#discussion_r4526993229
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/galene.nix b/nixos/tests/galene.nix
> @@ -1,92 +1,127 @@
> -{ runTest }:
> +{ runTest, pkgsLinux }:

I assumed this will lead to 4 instances of `pkgs` evaluated for each test so taking one top-level `pkgs` or `pkgsLinux` might be better for evaluation performance. (I might be wrong)

As for `pkgs` vs `pkgsLinux`, I guess if you are building this nixos test on darwin with a linux-builder enabled, then the `firefox` inside the vm should be a linux package and not a top-level `pkgs` which will be darwin.

Maybe a short comment is good to add, I'll add it.
