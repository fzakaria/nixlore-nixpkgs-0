From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.14.1 -> 0.15.1
Date: Sun, 07 Sep 2025 21:05:27 +0000
Message-ID: <435835.rc2328845208@nixpkgs.nixlore.dev>
In-Reply-To: <435835.rc2328840267@nixpkgs.nixlore.dev>
References: <435835@nixpkgs.nixlore.dev> <435835.rc2328840267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435835#discussion_r2328845208
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
> @@ -145,5 +145,8 @@ stdenv.mkDerivation (finalAttrs: {
>      teams = [ lib.teams.zig ];
>      mainProgram = "zig";
>      platforms = lib.platforms.unix;
> +    # Zig 0.15.1 fails some tests on x86_64-darwin thus we mark it broken
> +    # see https://github.com/ziglang/zig/issues/24974
> +    broken = stdenv.hostPlatform.system == "x86_64-darwin";

nixfmt unhappy 

```
 +    broken =
       > +      stdenv.hostPlatform.system == "x86_64-darwin" && lib.versionAtLeast finalAttrs.version "0.15";****
```
