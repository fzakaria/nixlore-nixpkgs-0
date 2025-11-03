From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kobweb-cli: init at 0.9.21
Date: Mon, 03 Nov 2025 14:39:20 +0000
Message-ID: <452229.rc2486714889@nixpkgs.nixlore.dev>
In-Reply-To: <452229.patch.e0ebe6d83295@nixpkgs.nixlore.dev>
References: <452229@nixpkgs.nixlore.dev> <452229.patch.e0ebe6d83295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452229#discussion_r2486714889
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kobweb-cli/package.nix b/pkgs/by-name/ko/kobweb-cli/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "kobweb-cli";
> +  version = "0.9.21";
> +
> +  src = fetchurl {
> +    url = "https://github.com/varabyte/kobweb-cli/releases/download/v${finalAttrs.version}/kobweb-${finalAttrs.version}.tar";
> +    sha256 = "sha256:0wy7jqzafr9w2d8l52ykqr5ify6xj029j7z3wv38sqc6zr7fvskp";
> +  };

> Won't change, because I want to fetch the release instead of the source code.

In that case the package should be named `kobweb-cli-bin` and `meta.sourceProvenance` should be set, to make that clear. But why not build it? Nixpkgs [supports gradle](https://github.com/NixOS/nixpkgs/blob/f46e110eec14b7bd463deadb40818c5324d0a48e/doc/languages-frameworks/gradle.section.md), and generally every package that can be built from source should be (and almost always is).
