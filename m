From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Sat, 20 Jun 2026 12:30:29 +0000
Message-ID: <514056.rc3446302506@nixpkgs.nixlore.dev>
In-Reply-To: <514056.patch.8e7dcb86111d@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev> <514056.patch.8e7dcb86111d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#discussion_r3446302506
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orc/package.nix b/pkgs/by-name/or/orc/package.nix
> @@ -4,10 +4,10 @@
> [...]
> -  file,
> -  docbook-xsl-nons,
> -  gtk-doc ? null,
> -  buildDevDoc ? gtk-doc != null,
> +  # FIXME: hotdoc errors out due to issues discovering libclang paths
> +  # See https://github.com/NixOS/nixpkgs/issues/514723
> +  hotdoc,
> +  buildDevDoc ? false,

**[non-blocking, a LOT of work needed to fix]** sad to see, but hotdoc is currently just being awful, so understandable. Probably needs someone to pick up hotdoc to get this working again.
