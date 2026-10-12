From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-fonts: init at 0.1.0
Date: Mon, 12 Oct 2026 08:05:15 +0000
Message-ID: <572622.rc4245841575@nixpkgs.nixlore.dev>
In-Reply-To: <572622.patch.67570627dc6a@nixpkgs.nixlore.dev>
References: <572622@nixpkgs.nixlore.dev> <572622.patch.67570627dc6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572622#discussion_r4245841575
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/craft-fonts/package.nix b/pkgs/by-name/cr/craft-fonts/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out
> +    cp -r fonts $out/fonts
> +
> +    install -d $out/share/doc/craft-fonts
> +    install -m644 ATTRIBUTION.md README.md LICENSE-MIT LICENSE-APACHE \
> +      $out/share/doc/craft-fonts/

As raised by nix-julia above, please use the [`installFont`](https://nixos.org/manual/nixpkgs/stable/#installfonts) hook.
