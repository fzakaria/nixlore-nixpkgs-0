From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagefind: 1.3.0 -> 1.4.0
Date: Sun, 07 Sep 2025 11:06:49 +0000
Message-ID: <439845.rc2328634523@nixpkgs.nixlore.dev>
In-Reply-To: <439845.patch.8f8e17ea5650@nixpkgs.nixlore.dev>
References: <439845@nixpkgs.nixlore.dev> <439845.patch.8f8e17ea5650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439845#discussion_r2328634523
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pagefind/default.nix b/pkgs/applications/misc/pagefind/default.nix
> @@ -23,75 +23,138 @@ let
> [...]
> -          "file://${lindera-unidic-src}"
> +      # add support for file:// urls
> +      patch -d $cargoDepsCopy/lindera-dictionary-*/ -p1 < ${./lindera-dictionary-support-file-paths.patch}
> +
> +      # patch urls
> +      ${lib.pipe finalAttrs.passthru.lindera-srcs [
> +        (lib.mapAttrsToList (
> +          key: src: ''

clever
