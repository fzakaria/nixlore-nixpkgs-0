From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.fetchtorrent: verify and delete in postFetch
Date: Wed, 12 Nov 2025 12:26:42 +0000
Message-ID: <458193.rc2518113570@nixpkgs.nixlore.dev>
In-Reply-To: <458193.rc2517840124@nixpkgs.nixlore.dev>
References: <458193@nixpkgs.nixlore.dev> <458193.rc2517840124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458193#discussion_r2518113570
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtorrent/tests.nix b/pkgs/build-support/fetchtorrent/tests.nix
> @@ -2,90 +2,130 @@
> [...]
> +
> +  # Fixed output derivation hash is identical for all derivations: the empty
> +  # directory.
> +  fetchtorrentWithHash =
> +    args:
> +    fetchtorrent (
> +      {
> +        hash = builtins.convertHash {

Ah, damn, it hadn't occurred to me that Nix versions might be a problem at all, and I'd figured referencing the common empty directory hash made sense.

Obvious quick fix is to just hard-code the correct hash here, but I wonder if it makes more sense to change `emptyDirectory` to use an SRA hash...
