From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sat, 02 May 2026 21:47:06 +0000
Message-ID: <482821.rc3177270502@nixpkgs.nixlore.dev>
In-Reply-To: <482821.patch.ad71265d353c@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.patch.ad71265d353c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3177270502
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -18,10 +18,23 @@ let
> [...]
> +    };
> +  } ./verify-vsix-signature-setup-hook.sh;
>    buildVscodeExtension = lib.extendMkDerivation {
>      constructDrv = stdenv.mkDerivation;
>      excludeDrvArgNames = [
>        "vscodeExtUniqueId"
> +      "signatureArchive"
> +      "allowMissingVsceSign"

Why exclude passing these down to `mkDerivation`? Isn't it useful to have `$signatureArchive` and `$allowMissingVsceSign` shell variables and `{ signatureArchive; allowMissingVsceSign; }` derivation attributes on the final package, and be able to read/override then via `finalAttrs`/`overrideAttrs` ?

Changing them will cause a rebuild _anyway_, so I don't see a benefit to excluding them. EDIT: and one of them is later un-excluded via `inherit`.
