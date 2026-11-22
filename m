From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-{tool,uefi-stub}: init at 1.2.0
Date: Sun, 22 Nov 2026 00:37:25 +0000
Message-ID: <496059.rc4655786676@nixpkgs.nixlore.dev>
In-Reply-To: <496059.patch.5863c98be03e@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev> <496059.patch.5863c98be03e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059#discussion_r4655786676
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lanzaboote-tool/package.nix b/pkgs/by-name/la/lanzaboote-tool/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    makeWrapper $out/bin/lzbt-systemd $out/bin/lzbt \
> +      --set PATH ${lib.makeBinPath runtimeDeps} \
> +      --set LANZABOOTE_STUB ${lib.getExe stub}
> +  '';
> +
> +  nativeCheckInputs = runtimeDeps;
> +
> +  passthru.updateScript = nix-update-script { };

Ideally, there should be a test that verify that stub is a valid UEFI binary, PE32. A small Python script with runCommand could do it.
