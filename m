From: "djedlajn" <djedlajn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mole-cleaner: init at 1.21.0
Date: Sat, 17 Jan 2026 11:13:16 +0000
Message-ID: <480523.rc2700958462@nixpkgs.nixlore.dev>
In-Reply-To: <480523.rc2696853523@nixpkgs.nixlore.dev>
References: <480523@nixpkgs.nixlore.dev> <480523.rc2696853523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480523#discussion_r2700958462
X-GitHub-Login: djedlajn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mole-cleaner/package.nix b/pkgs/by-name/mo/mole-cleaner/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # Install main script and lib directory together (script expects lib/ relative to itself)
> +    mkdir -p $out/bin
> +    cp mole $out/bin/mole
> +    chmod +x $out/bin/mole
> +    cp -r lib $out/bin/

`$out/Applications` is for macOS .app bundles. Mole is a CLI tool (bash script + Go binaries), not a .app bundle. Using `$out/libexec/mole` for the internal files with a wrapper in `$out/bin`.
