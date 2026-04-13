From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret2: init at 0.9.5
Date: Mon, 13 Apr 2026 17:34:57 +0000
Message-ID: <501874.rc3074737350@nixpkgs.nixlore.dev>
In-Reply-To: <501874.rc3073217777@nixpkgs.nixlore.dev>
References: <501874@nixpkgs.nixlore.dev> <501874.rc3073217777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501874#discussion_r3074737350
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapret2/package.nix b/pkgs/by-name/za/zapret2/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    "TGT=${placeholder "out"}/bin"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    ZAPRET_BASE="$out/share/zapret2"
> +    ZAPRET_RW="/etc/zapret2"

I'm going to move it to `env` so that it can be easily overridden in case users want to change the installation directories without having to fully overwrite the `installPhase`
