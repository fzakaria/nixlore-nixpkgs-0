From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:54:59 +0000
Message-ID: <525997.rc3378226593@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3378155716@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3378155716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378226593
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prototools/make-dist-info.nix b/pkgs/by-name/pr/prototools/make-dist-info.nix
> @@ -0,0 +1,14 @@
> [...]
> +  version,
> +}:
> +
> +writeText "${pname}-METADATA" ''
> +  Metadata-Version: 2.1
> +  Name: ${pname}
> +  Version: ${version}
> +''

Nix's indented string literals (`''...''`) automatically strip the minimum common leading whitespace from all content lines. All three lines share the same 2-space indent, so Nix removes it before writing the file. The resulting `METADATA` file has headers at column 0 — valid RFC 822 format.
