From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark as broken on darwin (last successful Hydra build 2025)
Date: Thu, 24 Sep 2026 19:36:55 +0000
Message-ID: <566570.rc4097684720@nixpkgs.nixlore.dev>
In-Reply-To: <566570.patch.a55fad909aaf@nixpkgs.nixlore.dev>
References: <566570@nixpkgs.nixlore.dev> <566570.patch.a55fad909aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566570#discussion_r4097684720
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyamg/default.nix b/pkgs/development/python-modules/pyamg/default.nix
> @@ -60,6 +60,7 @@ buildPythonPackage rec {
>      changelog = "https://github.com/pyamg/pyamg/blob/v${version}/changelog.md";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ stephen-huan ];
> -    broken = stdenv.hostPlatform.isDarwin && lib.versionAtLeast python.version "3.14";

Interesting, pyamg builds on python 3.13 in nixpkgs review (https://github.com/NixOS/nixpkgs/pull/502994#issuecomment-4121949386) but not on hydra. Error on hydra is `Trace/BPT trap: 5` (same as python 3.14 in the nixpkgs review). Any idea what might be going wrong / how I can debug if I don't have a Darwin device?
