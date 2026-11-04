From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/jellyfin-rpc: init at 1.12.0
Date: Wed, 04 Nov 2026 03:53:05 +0000
Message-ID: <573095.rc4463379878@nixpkgs.nixlore.dev>
In-Reply-To: <573095.patch.ee8689b0fa4b@nixpkgs.nixlore.dev>
References: <573095@nixpkgs.nixlore.dev> <573095.patch.ee8689b0fa4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573095#discussion_r4463379878
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-rpc/package.nix b/pkgs/by-name/je/jellyfin-rpc/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +        target = "macos-arm64";
> +        hash = "sha256-URAkRXiV/Ka313WVDurS/T9Pbe3wo2RHvD//C76DTwk=";
> +      };
> +    }
> +    .${stdenv.hostPlatform.system} or (throw "Unsupported platform: ${stdenv.hostPlatform.system}");
> +
> +  appIcon = fetchurl {
> +    url = "https://raw.githubusercontent.com/kennethsible/jellyfin-rpc/main/images/icon.png";

This very broken as we're not using a permalink, so the hash will change right out from under us. This must be fixed at a minimum
