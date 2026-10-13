From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update license metadata section with modern practices
Date: Tue, 13 Oct 2026 16:13:45 +0000
Message-ID: <573331.rc4261125777@nixpkgs.nixlore.dev>
In-Reply-To: <573331.patch.c720148d60fc@nixpkgs.nixlore.dev>
References: <573331@nixpkgs.nixlore.dev> <573331.patch.c720148d60fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573331#discussion_r4261125777
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -77,15 +77,18 @@ A link or a list of links to the location of Changelog for a package. A link may
> [...]
> +- Multiple licenses covering different parts of the package: `with lib.licenses; [ asl20 free ofl ]`.
> +- Multiple licenses covering the same part of a package, where users can select which to use: `with lib.licenses; OR [ mit asl20 ]`.
> +- Multiple licenses covering the same part of a package, where users are bound by the obligations of all (rare): `with lib.licenses; AND [ bsd3 gpl2Only ]`.
>  
> -For details, see [Licenses](#sec-meta-license).
> +The list of valid licenses is defined in [`nixpkgs/lib/licenses/licenses.nix`](https://github.com/NixOS/nixpkgs/blob/master/lib/licenses/licenses.nix).
> +See [Licenses](#sec-meta-license) for additional generic values.
> +Custom licenses may be specified directly in the `license` field, using the same format as in the license list.

We want to use `mkLicense` for custom licenses and not ad-hoc attr sets
