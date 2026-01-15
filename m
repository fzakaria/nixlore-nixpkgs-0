From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Thu, 15 Jan 2026 14:01:52 +0000
Message-ID: <480141.rc2694514279@nixpkgs.nixlore.dev>
In-Reply-To: <480141.patch.28096cc5e3d8@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev> <480141.patch.28096cc5e3d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#discussion_r2694514279
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/closure.nix b/pkgs/by-name/ni/nix-required-mounts/closure.nix
> @@ -19,7 +19,7 @@ runCommand "allowed-patterns.json"
>          let
>            prefix = "${builtins.storeDir}/";
>            # Has to start with a letter: https://github.com/NixOS/nix/blob/516e7ddc41f39ff939b5d5b5dc71e590f24890d4/src/libstore/build/local-derivation-goal.cc#L568
> -          exportName = ''references-${lib.strings.removePrefix prefix "${path}"}'';
> +          exportName = "references-${lib.strings.removePrefix prefix "${path}"}";

`nix-required-mounts` gets rebuilt by this change, due to `src = lib.cleanSource ./.`:
https://github.com/NixOS/nixpkgs/blob/1412caf7bf9e660f2f962917c14b1ea1c3bc695e/pkgs/by-name/ni/nix-required-mounts/package.nix#L40

The default `lib.cleanSource` filter does not filter out nix files:
https://github.com/NixOS/nixpkgs/blob/d786739a231243a0b79a025f4498680bc9bc02c2/lib/sources.nix#L36-L72

cc @SomeoneSerge
