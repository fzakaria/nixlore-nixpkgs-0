From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: fetch stdio patch to fix systemd procfs interactions
Date: Tue, 25 Nov 2025 11:01:05 +0000
Message-ID: <464534.rc2559553808@nixpkgs.nixlore.dev>
In-Reply-To: <464534.rc2559543227@nixpkgs.nixlore.dev>
References: <464534@nixpkgs.nixlore.dev> <464534.rc2559543227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464534#discussion_r2559553808
X-GitHub-Login: GrimmTheShrimp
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

How is this fetch any different than e.g. https://github.com/NixOS/nixpkgs/blob/4afcbefac7c4534b6c74ac53b99addfc63405073/pkgs/development/interpreters/guile/3.0.nix#L94 ? I am not super familiar with cgit, how do i do i obtain a stable link if not this?
