From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/cygwin: add cross bootstrap tools
Date: Thu, 01 Jan 2026 20:52:10 +0000
Message-ID: <475998.rc2656603760@nixpkgs.nixlore.dev>
In-Reply-To: <475998.rc2656599385@nixpkgs.nixlore.dev>
References: <475998@nixpkgs.nixlore.dev> <475998.rc2656599385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475998#discussion_r2656603760
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cygwin/make-bootstrap-tools.nix b/pkgs/stdenv/cygwin/make-bootstrap-tools.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +      inherit (pkgs.cygwin)
> +        newlib-cygwin
> +        w32api
> +        ;
> +
> +      curl = pkgs.curl.overrideAttrs (old: {
> +        # these use the build shebang

I might actually be able to remove this part now.  I think I originally did this when it was collecting the entire closure (like the freebsd bootstrap), and it was being bloated with build stuff.
