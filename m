From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtksourceview{3,4,5}: enable __structuredAttrs and strictDeps
Date: Thu, 30 Jul 2026 21:32:44 +0000
Message-ID: <538088.rc3686383498@nixpkgs.nixlore.dev>
In-Reply-To: <538088.patch.7595a7a03a5d@nixpkgs.nixlore.dev>
References: <538088@nixpkgs.nixlore.dev> <538088.patch.7595a7a03a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538088#discussion_r3686383498
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtksourceview/5.x.nix b/pkgs/development/libraries/gtksourceview/5.x.nix
> @@ -75,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeCheckInputs = [
>      xvfb-run
>      dbus
> +    libxml2 # xmllint

```suggestion
```

Doesn't seem to be required for version 5. But maybe consider adding it to `nativeBuildInputs` because of

```
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
```

during `buildPhase`.
