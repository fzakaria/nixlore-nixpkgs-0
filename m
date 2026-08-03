From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semcode: init at 0.1.1
Date: Mon, 03 Aug 2026 21:18:24 +0000
Message-ID: <543230.rc3707751255@nixpkgs.nixlore.dev>
In-Reply-To: <543230.rc3666286510@nixpkgs.nixlore.dev>
References: <543230@nixpkgs.nixlore.dev> <543230.rc3666286510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543230#discussion_r3707751255
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/semcode/package.nix b/pkgs/by-name/se/semcode/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  env = {
> +    OPENSSL_NO_VENDOR = true;
> +    PROTOC = lib.getExe' protobuf "protoc";
> +    ZSTD_SYS_USE_PKG_CONFIG = true;
> +  };
> +
> +  # Skip git tests that need git repository

Ok, if it's an actual `git clone` then it won't work because of the lack of internet access in the sandbox.
Sometimes software just need the git executable to do offline operations during tests.
