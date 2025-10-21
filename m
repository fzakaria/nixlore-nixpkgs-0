From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpmalloc: init at 1.4.5
Date: Tue, 21 Oct 2025 15:45:48 +0000
Message-ID: <451140.rc2448831286@nixpkgs.nixlore.dev>
In-Reply-To: <451140.patch.87c4c3a94b5e@nixpkgs.nixlore.dev>
References: <451140@nixpkgs.nixlore.dev> <451140.patch.87c4c3a94b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451140#discussion_r2448831286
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

I don't think we should be `throw`ing when there's an unsupported platform. Instead, we should be setting `meta.platforms` or `meta.broken` appropriately. This is because it becomes difficult for external things to identify whether or not something is actually broken or not.
