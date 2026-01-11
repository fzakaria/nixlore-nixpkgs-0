From: "ikcii" <ikcii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiosource: init at 1.4
Date: Sun, 11 Jan 2026 12:57:40 +0000
Message-ID: <473776.rc2679520534@nixpkgs.nixlore.dev>
In-Reply-To: <473776.rc2655147438@nixpkgs.nixlore.dev>
References: <473776@nixpkgs.nixlore.dev> <473776.rc2655147438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473776#discussion_r2679520534
X-GitHub-Login: ikcii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiosource/package.nix b/pkgs/by-name/au/audiosource/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +        lib.makeBinPath [
> +          python3
> +          android-tools
> +          pulseaudio
> +          coreutils
> +        ]
> +      }
> +  '';

> `--version` can be skipped here, now that `versionCheckHook` defaults to `--version` over `--help` first

The original script has no `--version`, and `--help` doesn't contain version number, aside from the fact that at one point it prints out the nix store path of the apk iirc I suppose, tho that doesn't feel too correct since it's the version number declared by us in `package.nix` rather than anywhere in the software itself and I *think* it doesn't work during the build process, unless the tests are ran post-install? Guess I could double check but still
