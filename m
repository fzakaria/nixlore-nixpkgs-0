From: "cappuccinocosmico" <cappuccinocosmico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emissary: include necessary dynamic library guis, and 0.3.1 -> 0.4.0
Date: Tue, 21 Apr 2026 17:19:04 +0000
Message-ID: <510027.rc3119210235@nixpkgs.nixlore.dev>
In-Reply-To: <510027.rc3118943917@nixpkgs.nixlore.dev>
References: <510027@nixpkgs.nixlore.dev> <510027.rc3118943917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510027#discussion_r3119210235
X-GitHub-Login: cappuccinocosmico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emissary/package.nix b/pkgs/by-name/em/emissary/package.nix
> @@ -2,39 +2,66 @@
> [...]
> -  cargoHash = "sha256-ZboA5wO3vitts6L/tQc23z7bIFmFdj1freXHBoDl06k=";
> +  cargoHash = "sha256-cP1ddtppcSUhl2G2C/Pd4+C/xqlB27/D12t5lFUfChQ=";
>  
>    nativeBuildInputs = [
>      pkg-config
> +  ]
> +  ++ lib.optionals stdenv.targetPlatform.isLinux [
> +    makeWrapper

Yeah great catch! Also checked that the UI was still working with the x11 and wayland build inputs removed, so I cleaned those up as well. I will try to catch these things better in future PRs :)
