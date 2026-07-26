From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad-bin: init at 10.0.6
Date: Sun, 26 Jul 2026 22:47:10 +0000
Message-ID: <545027.rc3653612468@nixpkgs.nixlore.dev>
In-Reply-To: <545027.patch.7166977dcfdf@nixpkgs.nixlore.dev>
References: <545027@nixpkgs.nixlore.dev> <545027.patch.7166977dcfdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545027#discussion_r3653612468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kicad-bin/package.nix b/pkgs/by-name/ki/kicad-bin/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +  passthru = {
> +    sources = {
> +      "aarch64-darwin" = fetchurl {
> +        url = "https://s3.cern.ch/kicad-downloads/osx/stable/kicad-unified-universal-${finalAttrs.version}.dmg";
> +        hash = "sha256-+oe6oUaUtsEsQtoSMLRzusicA7eDp02JxKBjGeXKv/4=";
> +      };
> +      "x86_64-darwin" = finalAttrs.passthru.sources."aarch64-darwin";

```suggestion
```
x86_64-darwin is no more and now that we only have one arch, we can simplify this a bit. Also sources in passthru is kinda through the back into the eyes. Please move it to srcs directly.
