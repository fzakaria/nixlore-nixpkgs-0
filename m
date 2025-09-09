From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitro: init at 0.3
Date: Tue, 09 Sep 2025 17:32:38 +0000
Message-ID: <441378.rc2334315306@nixpkgs.nixlore.dev>
In-Reply-To: <441378.rc2332549095@nixpkgs.nixlore.dev>
References: <441378@nixpkgs.nixlore.dev> <441378.rc2332549095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441378#discussion_r2334315306
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitro/package.nix b/pkgs/by-name/ni/nitro/package.nix
> @@ -0,0 +1,45 @@
> +{
> +  stdenv,
> +  fetchFromGitHub,
> +  installShellFiles,
> +  lib,
> +}:
> +
> +stdenv.mkDerivation rec {

I considered this, but ultimately decided not to since, while the default would have them being the same, I wasn't sure if they should *always* by the same. Changing the tag would require changing the rest of the `src` attribute anyways since you'd need to update the hash, and the changelog attribute is more related to the source than the version. 

Upstream has several changes since this version that haven't been packaged into a release yet. Packaging those would by necessity desync the version and src attributes.

If you still want me to make this change though, I will do so.
