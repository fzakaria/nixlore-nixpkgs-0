From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ue4demos: drop
Date: Sat, 07 Feb 2026 16:11:36 +0000
Message-ID: <487442.rc2777729716@nixpkgs.nixlore.dev>
In-Reply-To: <487442.rc2776775450@nixpkgs.nixlore.dev>
References: <487442@nixpkgs.nixlore.dev> <487442.rc2776775450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487442#discussion_r2777729716
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ue4demos/default.nix b/pkgs/games/ue4demos/default.nix
> @@ -19,7 +19,10 @@ let
>    buildDemo =
>      { name, src }:
>      stdenv.mkDerivation rec {
> -      inherit name src;
> +      pname = name;
> +      inherit (lib.trivial) version;

We can probably just drop them; the few I tested failed to run.

```
 /nix/store/mjybyzf51ws7a0ld5qz763q6zgp9hb4g-ue4demos-tappy_chicken/bin/TappyChicken: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```
