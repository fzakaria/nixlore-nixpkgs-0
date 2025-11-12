From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.fetchtorrent: verify and delete in postFetch
Date: Wed, 12 Nov 2025 10:52:20 +0000
Message-ID: <458193.rc2517840124@nixpkgs.nixlore.dev>
In-Reply-To: <458193.patch.92fe9345e507@nixpkgs.nixlore.dev>
References: <458193@nixpkgs.nixlore.dev> <458193.patch.92fe9345e507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458193#discussion_r2517840124
X-GitHub-Login: Ma27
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

Isn't the minimum Nix version to evaluate nixpkgs 2.18?

I'm pretty sure that this builtin was added later considering that e.g. Lix doesn't have it.
