From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.kilocode.kilo-code: init at 4.91.0
Date: Mon, 15 Sep 2025 14:24:53 +0000
Message-ID: <440997.rc2349190786@nixpkgs.nixlore.dev>
In-Reply-To: <440997.rc2347609969@nixpkgs.nixlore.dev>
References: <440997@nixpkgs.nixlore.dev> <440997.rc2347609969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440997#discussion_r2349190786
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2771,6 +2771,8 @@ let
>            };
>          };
>  
> +      kilocode.Kilo-Code = callPackage ./kilocode.Kilo-Code { };

The "exact" upstream name does not matter. All you are doing with this is breaking grepping for the name because the output package is normalize to lowercase. So nixpkgs developers will see the package named `kilocode.kilo-code` regardless of the casing in this file, then if they grep for that this line will not match it. So please, change it.
