From: "satoqz" <satoqz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openbao: 2.6.2 -> 2.7.0, openbaoPlugins: init, nixos/openbao: add plugins option
Date: Mon, 14 Sep 2026 14:39:49 +0000
Message-ID: <562994.rc4006315926@nixpkgs.nixlore.dev>
In-Reply-To: <562994.rc4005442666@nixpkgs.nixlore.dev>
References: <562994@nixpkgs.nixlore.dev> <562994.rc4005442666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562994#discussion_r4006315926
X-GitHub-Login: satoqz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openbao/plugins/kms-pkcs11/package.nix b/pkgs/by-name/op/openbao/plugins/kms-pkcs11/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-8hmws5BlE9nHYR2zPku0iavF57Q0IdH/Hobrmg0lNVU=";
> +
> +  meta = {
> +    description = "OpenBao KMS plugin for Auto Unseal and External Keys via PKCS#11";
> +    maintainers = with lib.maintainers; [ kranzes ];
> +    platforms = lib.platforms.linux;

Likely not in production, but it might be nice to have for local testing against software tokens already packaged for darwin in nixpkgs (softhsm, kryoptic, ...). Since nixpkgs has a pretty good linux<->darwin compatibility story I figured some might expect this to work? It's also an unnecessary inconsistency given the other plugins would ship on darwin as-is.
