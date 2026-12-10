From: "shunueda" <shunueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spork: init at 1.3.0
Date: Thu, 10 Dec 2026 20:09:44 +0000
Message-ID: <600433.rc4878510350@nixpkgs.nixlore.dev>
In-Reply-To: <600433.patch.22061269dc5c@nixpkgs.nixlore.dev>
References: <600433@nixpkgs.nixlore.dev> <600433.patch.22061269dc5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600433#discussion_r4878510350
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spork/package.nix b/pkgs/by-name/sp/spork/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  # Some tests listen on localhost
> +  __darwinAllowLocalNetworking = true;
> +
> +  # test/suite-pm.janet installs test-bundle, which builds a static executable
> +  installCheckInputs = lib.optionals (stdenv.hostPlatform.libc == "glibc") [
> +    stdenv.cc.libc.out
> +    stdenv.cc.libc.static
> +  ];

Credit to [go](https://github.com/NixOS/nixpkgs/blob/4d32be5ef474bfdd57d7074c70e61e1f029b62af/pkgs/development/compilers/go/generic.nix#L41)
