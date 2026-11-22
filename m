From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-{tool,uefi-stub}: init at 1.2.0
Date: Sun, 22 Nov 2026 00:36:39 +0000
Message-ID: <496059.rc4655784479@nixpkgs.nixlore.dev>
In-Reply-To: <496059.patch.5863c98be03e@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev> <496059.patch.5863c98be03e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059#discussion_r4655784479
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lanzaboote-tool/package.nix b/pkgs/by-name/la/lanzaboote-tool/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  nativeBuildInputs = [
> +    makeBinaryWrapper
> +  ];
> +
> +  postInstall = ''
> +    # Clean PATH to only contain what we need to do objcopy
> +    makeWrapper $out/bin/lzbt-systemd $out/bin/lzbt \
> +      --set PATH ${lib.makeBinPath runtimeDeps} \

Don't seal PATH otherwise measured boot will fail here. systemd-pcrlock is also needed.
We use --prefix in upstream.
