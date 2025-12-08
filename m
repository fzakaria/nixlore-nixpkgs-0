From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-utils: add unpackVsixSetupHook
Date: Mon, 08 Dec 2025 16:35:01 +0000
Message-ID: <464215.rc2599310574@nixpkgs.nixlore.dev>
In-Reply-To: <464215.patch.e24a734076ea@nixpkgs.nixlore.dev>
References: <464215@nixpkgs.nixlore.dev> <464215.patch.e24a734076ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464215#discussion_r2599310574
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -6,10 +6,40 @@
> [...]
> +  unpackVsixSetupHook = (
> +    makeSetupHook
> +      {
> +        name = "unpack-vsix-setup-hook";
> +        propagatedBuildInputs = [ unzip ];
> +        substitutions = {
> +          shell = "${bashNonInteractive}/bin/bash";
> +          unzip = "${unzip}/bin/unzip";

Pick between:

- Substituting the absolute path of the unzip binary
- Adding `unzip` to `propagatedBuildInputs`
