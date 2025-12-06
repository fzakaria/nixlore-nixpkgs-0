From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neocities-deploy: init at 0.1.21
Date: Sat, 06 Dec 2025 17:17:46 +0000
Message-ID: <468347.rc2595149284@nixpkgs.nixlore.dev>
In-Reply-To: <468347.patch.66f668b418ec@nixpkgs.nixlore.dev>
References: <468347@nixpkgs.nixlore.dev> <468347.patch.66f668b418ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468347#discussion_r2595149284
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neocities-deploy/package.nix b/pkgs/by-name/ne/neocities-deploy/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    hash = "sha256-m5uC4HiT4uHaXOt0NdXkd/eM/VRWBaqpW2tgeBPKGbs=";
> +  };
> +  cargoHash = "sha256-WJFOmxCOsduxDwj0KTga/oi6hCE/UJ1Je6wxtrKz+EY=";
> +  doCheck = false; # This package tests are impure
> +  meta = with lib; {
> +    description = "A command-line tool for deploying your Neocities site";
> +    homepage = "https://github.com/kugland/neocities-deploy";
> +    license = licenses.gpl3;

The license specification `licenses.gpl3` is ambiguous. Per nixpkgs conventions, this should be either `licenses.gpl3Only` or `licenses.gpl3Plus` to clarify whether later versions of GPL-3 are allowed. Check the upstream repository's LICENSE file to determine which is appropriate.
```suggestion
    license = licenses.gpl3Plus;
```
