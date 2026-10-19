From: "Kasifrasi" <Kasifrasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Mon, 19 Oct 2026 23:17:11 +0000
Message-ID: <574874.rc4319845884@nixpkgs.nixlore.dev>
In-Reply-To: <574874.rc4319273494@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.rc4319273494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4319845884
X-GitHub-Login: Kasifrasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -13,14 +13,27 @@
> [...]
> +  libxrandr,
> +  libxkbcommon,
> +  libxcursor,
> +  libxi,
>  }:
> +# The Rust CEF bindings in Cargo.cef.lock target CEF 151.
> +assert lib.assertMsg (lib.versions.major cef-binary.version == "151")
> +  "readest: check the Rust CEF bindings before using cef-binary ${cef-binary.version} (expected CEF 151)";

Thanks! It's fixed.
