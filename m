From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Mon, 22 Dec 2025 13:35:36 +0000
Message-ID: <473267.rc2639901513@nixpkgs.nixlore.dev>
In-Reply-To: <473267.patch.dd173a4c8f3b@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev> <473267.patch.dd173a4c8f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#discussion_r2639901513
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
> @@ -139,17 +143,53 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      "i686-linux" = "i686";
> +      "x86_64-linux" = "x86_64";
> +      "aarch64-linux" = "aarch64";
> +    }
> +    ."${stdenv.hostPlatform.system}";
> +
> +  postInstall = ''
> +    cp "$out/share/openxr/1/openxr_monado.json" "$out/share/openxr/1/openxr_monado.$platformPath.json"

Shouldn't this be a `mv`? Wouldn't this conflict with symlinkJoin use cases?
