From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: fetch stdio patch to fix systemd procfs interactions
Date: Tue, 25 Nov 2025 11:09:06 +0000
Message-ID: <464534.rc2559578655@nixpkgs.nixlore.dev>
In-Reply-To: <464534.rc2559543227@nixpkgs.nixlore.dev>
References: <464534@nixpkgs.nixlore.dev> <464534.rc2559543227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464534#discussion_r2559578655
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
> @@ -94,6 +94,13 @@ stdenv.mkDerivation rec {
>        url = "https://www.openwall.com/lists/musl/2025/02/13/1/2";
>        hash = "sha256-BiD87k6KTlLr4ep14rUdIZfr2iQkicBYaSTq+p6WBqE=";
>      })
> +    (fetchurl {
> +      # required for systemd user namespacing and oomd to work correctly on musl
> +      # drop next release
> +      name = "stdio-skip-empty-iovec-when-buffering-is-disabled.patch";
> +      url = "https://git.musl-libc.org/cgit/musl/patch/?id=fde29c04adbab9d5b081bf6717b5458188647f1c";

That link is, correctly, fetchpatched.  fetchpatch normalizes patches to remove stuff like the cgit version at the bottom, which would otherwise break our hashes when cgit is updated.  Here, you are using fetchurl, which does not do that.
