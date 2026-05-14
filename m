From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] priviblur: init at 0-unstable-2025-08-27
Date: Thu, 14 May 2026 18:50:52 +0000
Message-ID: <519189.rc3243559649@nixpkgs.nixlore.dev>
In-Reply-To: <519189.patch.e4b14373c5b7@nixpkgs.nixlore.dev>
References: <519189@nixpkgs.nixlore.dev> <519189.patch.e4b14373c5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519189#discussion_r3243559649
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/priviblur/package.nix b/pkgs/by-name/pr/priviblur/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +    makeWrapper ${python3Packages.python.interpreter} $out/bin/${finalAttrs.pname} \
> +      --set PYTHONPATH "$PYTHONPATH:$out/share/${finalAttrs.pname}" \
> +      --add-flags "-m" \
> +      --add-flags "src.server"
> +
> +    runHook postInstall
> +  '';

```suggestion
  postInstall = ''
    mkdir -p $out/share/${finalAttrs.pname} $out/bin
    cp -r src locales assets $out/share/${finalAttrs.pname}/
    touch $out/share/${finalAttrs.pname}/src/__init__.py

    makeWrapper ${python3Packages.python.interpreter} $out/bin/${finalAttrs.pname} \
      --set PYTHONPATH "$PYTHONPATH:$out/share/${finalAttrs.pname}" \
      --add-flags "-m" \
      --add-flags "src.server"
  '';
```
Could we move this to a `postInstall` ?
