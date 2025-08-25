From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Mon, 25 Aug 2025 07:47:58 +0000
Message-ID: <436160.rc2297373702@nixpkgs.nixlore.dev>
In-Reply-To: <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2297373702
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper ${python3Packages.python}/bin/python3 $out/bin/nmgui \
> +      --add-flags "$out/opt/nmgui/app/main.py" \
> +      "''${gappsWrapperArgs[@]}"
> +  '';

you should reference the interpreter through nix, that will be more robust e.g. when building against pypy or against python4 if that ever exists.
You should also add the PYTHONPATH here, or else everything breaks.

```suggestion
  postFixup = ''
    makeWrapper ${python3Packages.python.interpreter} $out/bin/nmgui \
      --prefix PYTHONPATH : "$PYTHONPATH" \
      --add-flags "$out/opt/nmgui/app/main.py" \
      ''${gappsWrapperArgs[@]}
  '';
```
