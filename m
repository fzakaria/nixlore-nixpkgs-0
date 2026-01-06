From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: fix darwin env regression by disabling singleBinary
Date: Tue, 06 Jan 2026 23:29:39 +0000
Message-ID: <457703.rc2666594501@nixpkgs.nixlore.dev>
In-Reply-To: <457703.patch.1c84e866a8ca@nixpkgs.nixlore.dev>
References: <457703@nixpkgs.nixlore.dev> <457703.patch.1c84e866a8ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457703#discussion_r2666594501
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coreutils/package.nix b/pkgs/by-name/co/coreutils/package.nix
> @@ -34,6 +34,7 @@
>  
>  assert aclSupport -> acl != null;
>  assert selinuxSupport -> libselinux != null && libsepol != null;
> +assert stdenv.hostPlatform.isDarwin -> singleBinary == false; # https://debbugs.gnu.org/cgi/bugreport.cgi?bug=79714

Why should we assert against this? It seems that this shouldn't be a show-stopper for most people who might prefer a single-binary setup, no?
