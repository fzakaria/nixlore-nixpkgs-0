From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpm{,-unwrapped}: init at 2026.7
Date: Mon, 05 Oct 2026 09:53:23 +0000
Message-ID: <558921.rc4182714886@nixpkgs.nixlore.dev>
In-Reply-To: <558921.patch.6c988b73c41b@nixpkgs.nixlore.dev>
References: <558921@nixpkgs.nixlore.dev> <558921.patch.6c988b73c41b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558921#discussion_r4182714886
X-GitHub-Login: arunoruto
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

Any reason its exclusive to darwin machines?
