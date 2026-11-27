From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspycmd: 9.1 -> 11.2
Date: Fri, 27 Nov 2026 21:20:25 +0000
Message-ID: <580697.rc4723722268@nixpkgs.nixlore.dev>
In-Reply-To: <580697.patch.97b17a69a490@nixpkgs.nixlore.dev>
References: <580697@nixpkgs.nixlore.dev> <580697.patch.97b17a69a490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580697#discussion_r4723722268
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/il/ilspycmd/package.nix b/pkgs/by-name/il/ilspycmd/package.nix
> @@ -17,13 +17,18 @@ buildDotnetModule.override
> [...]
>        tag = "v${finalAttrs.version}";
> -      hash = "sha256-YkZEStCI6Omu8HgClm5qHnXxm5pKJVILtbydY8vAFic=";
> +      hash = "sha256-0QxVGaWfAfArHHqW8zmPAFHu7X3MmHVLEgDwqF4KS9w=";
> +      # this isn't deterministic: https://github.com/NixOS/nixpkgs/issues/8567
> +      # figure out a way to do this using https://github.com/NixOS/nixpkgs/pull/465497
> +      # required for full version to be set properly
> +      # leaveDotGit = true;
> +      # deepClone = true;

did you try postCheckout?
