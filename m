From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swtpm: 0.10.1 -> 0.10.1-unstable-2026-05-21
Date: Wed, 27 May 2026 06:30:25 +0000
Message-ID: <524592.rc3308877370@nixpkgs.nixlore.dev>
In-Reply-To: <524592.patch.b5ea1ced768b@nixpkgs.nixlore.dev>
References: <524592@nixpkgs.nixlore.dev> <524592.patch.b5ea1ced768b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524592#discussion_r3308877370
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swtpm/package.nix b/pkgs/by-name/sw/swtpm/package.nix
> @@ -84,7 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    configureFlags = [
>      "--localstatedir=/var"
> -    "--with-gnutls"

Hey, this might cause issues. `gnutls` is not enabled by default anymore, and in an effort to maintain behavior i enabled it here explicitly. This should probably not be removed.
