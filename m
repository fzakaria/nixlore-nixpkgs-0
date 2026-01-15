From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darkice: 1.5 -> 1.6
Date: Thu, 15 Jan 2026 14:29:57 +0000
Message-ID: <480307.rc2694616168@nixpkgs.nixlore.dev>
In-Reply-To: <480307.patch.d8bd36000a8d@nixpkgs.nixlore.dev>
References: <480307@nixpkgs.nixlore.dev> <480307.patch.d8bd36000a8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480307#discussion_r2694616168
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/darkice/package.nix b/pkgs/by-name/da/darkice/package.nix
> @@ -12,18 +12,25 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://github.com/rafael2k/darkice/releases/download/v${version}/darkice-${version}.tar.gz";
> -    sha256 = "sha256-GLTEVzp8z+CcEJTrV5gVniqYkhBupi11OTP28qdGBY4=";
> +  src = fetchFromGitHub {
> +    owner = "rafael2k";
> +    repo = "darkice";
> +    rev = "refs/tags/v${finalAttrs.version}";

this should be `tag = "v${finalAttrs.version}"` instead

see https://nixos.org/manual/nixpkgs/stable/#fetchfromgithub
