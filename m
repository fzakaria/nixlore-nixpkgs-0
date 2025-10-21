From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpmalloc: init at 1.4.5
Date: Tue, 21 Oct 2025 16:55:53 +0000
Message-ID: <451140.rc2449048684@nixpkgs.nixlore.dev>
In-Reply-To: <451140.rc2448831286@nixpkgs.nixlore.dev>
References: <451140@nixpkgs.nixlore.dev> <451140.rc2448831286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451140#discussion_r2449048684
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpmalloc/package.nix b/pkgs/by-name/rp/rpmalloc/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +    (
> +      if stdenv.cc.isGNU then
> +        "gcc"
> +      else if stdenv.cc.isClang then
> +        "clang"
> +      else
> +        throw "unsupported compiler"
> +    )

What does clang have to do with the `platforms` and `arch` attr sets? If `arch.${stdenv.hostPlatform.node.arch}` doesn't exist, it'll trip an eval failure instead of being marked as a broken or unsupported platform.
