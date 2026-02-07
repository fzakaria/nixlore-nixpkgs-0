From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] requireFile: use lib.extendMkDerivation
Date: Sat, 07 Feb 2026 07:46:12 +0000
Message-ID: <487780.rc2777225974@nixpkgs.nixlore.dev>
In-Reply-To: <487780.patch.c6e75196c77b@nixpkgs.nixlore.dev>
References: <487780@nixpkgs.nixlore.dev> <487780.patch.c6e75196c77b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487780#discussion_r2777225974
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -907,67 +907,77 @@ rec {
> [...]
> +        name ? null,
> +        sha256 ? null,
> +        sha1 ? null,
> +        hash ? null,
> +        url ? null,
> +        message ? null,
> +        hashMode ? "flat",
> +        ...

Do we need to add an ellipsis here?

If not, we can remove this line and pass `inheritFunctionArgs = false` to `lib.extendMkDerivation` below.
