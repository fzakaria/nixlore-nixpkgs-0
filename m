From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: verify that licenses aren't derivations
Date: Mon, 11 May 2026 04:30:24 +0000
Message-ID: <518906.rc3216358631@nixpkgs.nixlore.dev>
In-Reply-To: <518906.rc3216342963@nixpkgs.nixlore.dev>
References: <518906@nixpkgs.nixlore.dev> <518906.rc3216342963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518906#discussion_r3216358631
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -338,7 +339,10 @@ let
>          let
>            # TODO disallow `str` licenses, use a module
>            licenseType = union [
> -            (attrsOf any)
> +            (intersection [
> +              (attrsOf any)

Ah, at least the verify function optimizes this for us. Still, silly to not use `attrs`.
