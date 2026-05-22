From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity: rename to antigravity-ide; 1.23.2 -> 2.1.1
Date: Fri, 22 May 2026 21:55:20 +0000
Message-ID: <522168.rc3291384315@nixpkgs.nixlore.dev>
In-Reply-To: <522168.rc3288246053@nixpkgs.nixlore.dev>
References: <522168@nixpkgs.nixlore.dev> <522168.rc3288246053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522168#discussion_r3291384315
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -193,8 +195,16 @@ stdenv.mkDerivation (
>          updateScript
>          vscodeVersion
>          ;
> -      fhs = fhs { };
> -      fhsWithPackages = f: fhs { additionalPkgs = f; };
> +      fhs = (fhs { }).overrideAttrs (old: {
> +        strictDeps = true;

> There should be a better way to inherit them in builder, without overrideAttrs. New instances of overrideAttrs shouldn't be introduced

The only other way I can think of right now is adding something like this to the `build-fhs-env-bubblewrap/default.nix`:

```nix
    // lib.optionalAttrs (args ? strictDeps) {
      inherit (args) strictDeps;
    }
    // lib.optionalAttrs (args ? __structuredAttrs) {
      inherit (args) __structuredAttrs;
    }
 ```
 
 I don't know if this is preferred?
