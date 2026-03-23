From: "DeimElias" <DeimElias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbz: init at 1.2.2
Date: Mon, 23 Mar 2026 06:56:15 +0000
Message-ID: <498106.rc2973212702@nixpkgs.nixlore.dev>
In-Reply-To: <498106.patch.74247edddfff@nixpkgs.nixlore.dev>
References: <498106@nixpkgs.nixlore.dev> <498106.patch.74247edddfff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498106#discussion_r2973212702
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbz/package.nix b/pkgs/by-name/qb/qbz/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    wrapProgram $out/bin/qbz \
> +      --prefix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [
> +          libappindicator
> +          libayatana-appindicator
> +        ]
> +      }
> +  '';

```suggestion
  preFixup = ''
    gappsWrapperArgs+=(
        --prefix LD_LIBRARY_PATH : ${
          lib.makeLibraryPath [
            libappindicator
            libayatana-appindicator
          ]
        }
    )
  '';
```
