From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvsneslib: 4.2.0 -> 4.8.0
Date: Sun, 06 Dec 2026 13:09:16 +0000
Message-ID: <596844.rc4816892971@nixpkgs.nixlore.dev>
In-Reply-To: <596844.patch.e35f38d76a7c@nixpkgs.nixlore.dev>
References: <596844@nixpkgs.nixlore.dev> <596844.patch.e35f38d76a7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596844#discussion_r4816892971
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pv/pvsneslib/package.nix b/pkgs/by-name/pv/pvsneslib/package.nix
> @@ -3,79 +3,71 @@
> [...]
>  
> +  # Same files as upstream's release target
>    installPhase = ''
>      runHook preInstall
> -    cp -r . $out
> +
> +    mkdir -p $out/pvsneslib
> +    cp -r devkitsnes snes-examples vscode-template $out

Since there is an example (`snes-examples`) we should try to compile it in a `checkPhase`.
