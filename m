From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Wed, 22 Oct 2025 14:40:10 +0000
Message-ID: <454213.rc2452341444@nixpkgs.nixlore.dev>
In-Reply-To: <454213.patch.fe8255d90ba5@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev> <454213.patch.fe8255d90ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#discussion_r2452341444
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bentopdf/package.nix b/pkgs/by-name/be/bentopdf/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +    mkdir -p $out
> +    cp -r dist/* $out/
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests.simple = finalAttrs.finalPackage.overrideAttrs { SIMPLE_MODE = "true"; };

I did not realize that you want make use of bentopdf.simple at first glance and thought you want a passthru.tests attribute. Now we have another option to use simpleMode. This tests attribute will only check build for simpleMode variant (but we do not know if it is really simple mode from the success build of bentopdf.tests.simple). You can keep or delete this line as you wish.
