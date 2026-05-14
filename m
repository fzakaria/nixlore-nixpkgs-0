From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] furmark: 2.3.0.0 -> 2.10.2
Date: Thu, 14 May 2026 20:22:59 +0000
Message-ID: <518580.rc3244062729@nixpkgs.nixlore.dev>
In-Reply-To: <518580.patch.5d6fde1c8f57@nixpkgs.nixlore.dev>
References: <518580@nixpkgs.nixlore.dev> <518580.patch.5d6fde1c8f57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518580#discussion_r3244062729
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/furmark/package.nix b/pkgs/by-name/fu/furmark/package.nix
> @@ -18,38 +19,42 @@ let
> [...]
>      "i686-linux" = {
>        url = "https://gpumagick.com/downloads/files/2024/furmark2/FurMark_${versions.i686-linux}_linux32.zip";
>        hash = "sha256-yXd90FgL3WbTga5x0mXT40BonA2NQtqLzRVzn4s4lLc=";
>      };
>    };
> +
> +  is7z =
> +    (stdenv.hostPlatform.system == "x86_64-linux") || (stdenv.hostPlatform.system == "aarch64-linux");

Just replace it with `stdenv.hostPlatform.isLinux`
