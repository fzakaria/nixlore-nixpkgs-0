From: "pyle" <pyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plugp100: 5.1.5 -> 6.0.0.dev2
Date: Thu, 30 Jul 2026 10:26:55 +0000
Message-ID: <545576.rc3681937267@nixpkgs.nixlore.dev>
In-Reply-To: <545576.rc3652404131@nixpkgs.nixlore.dev>
References: <545576@nixpkgs.nixlore.dev> <545576.rc3652404131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545576#discussion_r3681937267
X-GitHub-Login: pyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plugp100/default.nix b/pkgs/development/python-modules/plugp100/default.nix
> @@ -17,24 +18,28 @@
> [...]
> +  pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "petretiandrea";
>      repo = "plugp100";
> -    tag = finalAttrs.version;
> -    sha256 = "sha256-bPjgyScHxiUke/M5S6BOw7df7wbNuSy5ouVIK5guWxw=";
> +    tag = lib.replaceStrings [ "dev" ] [ "-dev." ] finalAttrs.version;

cheers!
