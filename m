From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xray: 26.9.9 -> 26.10.31
Date: Mon, 02 Nov 2026 22:17:37 +0000
Message-ID: <576986.rc4448452107@nixpkgs.nixlore.dev>
In-Reply-To: <576986.patch.6c5dc0b745f3@nixpkgs.nixlore.dev>
References: <576986@nixpkgs.nixlore.dev> <576986.patch.6c5dc0b745f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576986#discussion_r4448452107
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xray/package.nix b/pkgs/by-name/xr/xray/package.nix
> @@ -5,24 +5,33 @@
> [...]
> +
> +  patches = [
> +    ./use-system-certs.patch
> +  ];
> +
> +  postPatch = ''
> +    sed -i '/golang\.org\/x\/crypto\/x509roots\/fallback/d' go.mod
> +    sed -i '/golang\.org\/x\/crypto\/x509roots\/fallback/d' go.sum

can these use `substituteInPlace` instead?
