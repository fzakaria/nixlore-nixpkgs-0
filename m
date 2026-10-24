From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libpng12: drop
Date: Sat, 24 Oct 2026 14:03:34 +0000
Message-ID: <577920.rc4367354165@nixpkgs.nixlore.dev>
In-Reply-To: <577920.patch.de779802a861@nixpkgs.nixlore.dev>
References: <577920@nixpkgs.nixlore.dev> <577920.patch.de779802a861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577920#discussion_r4367354165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pngtools/package.nix b/pkgs/by-name/pn/pngtools/package.nix
> @@ -1,22 +1,41 @@
> [...]
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    docbook2x
> +  ];
> +
> +  env.SGML_CATALOG_FILES = lib.concatStringsSep ":" [
> +    "${docbook_sgml_dtd_45}/sgml/dtd/docbook-4.5/docbook.cat"
> +  ];

```suggestion
  env.SGML_CATALOG_FILES = "${docbook_sgml_dtd_45}/sgml/dtd/docbook-4.5/docbook.cat";
```
