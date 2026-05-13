From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-utils: add unpackVsixSetupHook
Date: Wed, 13 May 2026 11:18:45 +0000
Message-ID: <464215.rc3233710732@nixpkgs.nixlore.dev>
In-Reply-To: <464215.patch.e24a734076ea@nixpkgs.nixlore.dev>
References: <464215@nixpkgs.nixlore.dev> <464215.patch.e24a734076ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464215#discussion_r3233710732
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -6,10 +6,18 @@
> [...]
>    jq,
>    vscode-extension-update-script,
>  }:
>  let
> +  unpackVsixSetupHook = makeSetupHook {
> +    name = "unpack-vsix-setup-hook";
> +    substitutions = {
> +      unzip = "${unzip}/bin/unzip";

I don't think this works during cross-compilation?
