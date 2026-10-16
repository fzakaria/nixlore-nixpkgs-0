From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle-components.isabelle-linter: bring isabelle-linter in-sync with nixpkgs' isabelle and add tests
Date: Fri, 16 Oct 2026 06:09:21 +0000
Message-ID: <574437.rc4291445671@nixpkgs.nixlore.dev>
In-Reply-To: <574437.patch.99ef60efece5@nixpkgs.nixlore.dev>
References: <574437@nixpkgs.nixlore.dev> <574437.patch.99ef60efece5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574437#discussion_r4291445671
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/components/isabelle-linter.nix b/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
> @@ -7,15 +7,21 @@
>  
>  stdenvNoCC.mkDerivation rec {
>    pname = "isabelle-linter";
> -  version = "2025-1-1.0.0";
> +  version = "${isabelle.version}-1.0.0";

I don't like this, isabelle-linter isn't guaranteed to update when isabelle updates, so this could just force us to hold back isabelle updates until a linter is available.
```suggestion
  version = "2025-2-1.0.0";
```
