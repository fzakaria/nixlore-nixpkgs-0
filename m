From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Rocq platform 9.0 update
Date: Mon, 02 Feb 2026 07:39:05 +0000
Message-ID: <485359.rc2752969745@nixpkgs.nixlore.dev>
In-Reply-To: <485359.patch.5b017e625f42@nixpkgs.nixlore.dev>
References: <485359@nixpkgs.nixlore.dev> <485359.patch.5b017e625f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485359#discussion_r2752969745
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/LibHyps/default.nix b/pkgs/development/coq-modules/LibHyps/default.nix
> @@ -2,20 +2,23 @@
> [...]
> +  defaultVersion = if (lib.versions.range "8.11" "9.0") coq.version then "2.0.8" else null;
>    release = {
>      "2.0.8".sha256 = "sha256-u8T7ZWfgYNFBsIPss0uUS0oBvdlwPp3t5yYIMjYzfLc=";
>    };
>  
>    configureScript = "./configure.sh";
>  
> +  propagatedBuildInputs = lib.optional (lib.versions.isGe coq.coq-version "9.0") stdlib;

If you want to save a switch, you can just
```suggestion
  propagatedBuildInputs = stdlib;
```
since stdlib is an empty package for Coq <= 8.20.
