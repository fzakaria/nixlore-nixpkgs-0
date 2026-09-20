From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: fix auto_connect failures
Date: Sun, 20 Sep 2026 11:20:37 +0000
Message-ID: <564824.rc4056818540@nixpkgs.nixlore.dev>
In-Reply-To: <564824.patch.08db0d94eca8@nixpkgs.nixlore.dev>
References: <564824@nixpkgs.nixlore.dev> <564824.patch.08db0d94eca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564824#discussion_r4056818540
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad/package.nix b/pkgs/by-name/mu/mullvad/package.nix
> @@ -15,7 +15,7 @@
>    versionCheckHook,
>  }:
>  
> -rustPlatform.buildRustPackage (finalAttrs: {
> +rustPlatform.buildRustPackage (finalAttrs: rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```

`finalAttrs` can be used to recursively access attributes.
