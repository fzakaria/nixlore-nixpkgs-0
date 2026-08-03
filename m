From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sstorytime: init at 0-unstable-2026-08-12
Date: Mon, 03 Aug 2026 18:17:18 +0000
Message-ID: <548837.rc3706637001@nixpkgs.nixlore.dev>
In-Reply-To: <548837.patch.61a85857c6f0@nixpkgs.nixlore.dev>
References: <548837@nixpkgs.nixlore.dev> <548837.patch.61a85857c6f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548837#discussion_r3706637001
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sstorytime/package.nix b/pkgs/by-name/ss/sstorytime/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +  patches = [
> +    ./configurable-ports-and-certs.patch
> +  ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  # Upstream Makefile runs CSS codegen + certs; CSS is in tree, certs at runtime.
> +  postPatch = ''

this is probably very uncommon to do so in nixpkgs to do this. should be moved into a vendored patch file. also consider upstreaming a fix?
