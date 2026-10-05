From: "sopyb" <sopyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpm{,-unwrapped}: init at 2026.7
Date: Mon, 05 Oct 2026 10:44:26 +0000
Message-ID: <558921.rc4183116311@nixpkgs.nixlore.dev>
In-Reply-To: <558921.rc4182714886@nixpkgs.nixlore.dev>
References: <558921@nixpkgs.nixlore.dev> <558921.rc4182714886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558921#discussion_r4183116311
X-GitHub-Login: sopyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm-unwrapped/package.nix b/pkgs/by-name/mp/mpm-unwrapped/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D ${finalAttrs.src} $out/bin/mpm
> +    runHook postInstall
> +  '';
> +
> +  doInstallCheck = stdenvNoCC.hostPlatform.isDarwin;

The Nix sandbox doesn't have a working dynamic linker, so the unwrapped version can't run – or that's how I understand it, feel free to correct me – so the test can only run on Darwin. I noticed the wrapper doesn't have a `doInstallCheck` so I assumed it doesn't run any tests.
