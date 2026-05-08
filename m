From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Fri, 08 May 2026 23:23:38 +0000
Message-ID: <514876.rc3211848679@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3211848679
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    $out/bin/M2 --check 1
> +    runHook postInstallCheck
> +  '';
> +
> +  doInstallCheck = true;
> +

```suggestion

  passthru.tests = {
    core =
      runCommand "macaulay2-core-tests"
        {
          nativeBuildInputs = [
            finalAttrs.finalPackage
            writableTmpDirAsHomeHook
          ];
        }
        ''
          M2 --check 2 && touch $out
        '';

    all-packages =
      runCommand "macaulay2-all-package-tests"
        {
          nativeBuildInputs = [
            finalAttrs.finalPackage
            writableTmpDirAsHomeHook
          ];
        }
        ''
          M2 --check 3 && touch $out
        '';
  };
  
```
Maybe we can have the more thorough tests accessible through `passthru.tests`.
