From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-utils: add unpackVsixSetupHook
Date: Mon, 08 Dec 2025 17:17:28 +0000
Message-ID: <464215.rc2599455941@nixpkgs.nixlore.dev>
In-Reply-To: <464215.rc2599310574@nixpkgs.nixlore.dev>
References: <464215@nixpkgs.nixlore.dev> <464215.rc2599310574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464215#discussion_r2599455941
X-GitHub-Login: xiaoxiangmoe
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

use `@unzip@` to reduce propagatedBuildInputs
