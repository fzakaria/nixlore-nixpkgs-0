From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: fix darwin env regression by disabling singleBinary
Date: Thu, 08 Jan 2026 01:57:39 +0000
Message-ID: <457703.rc2670607697@nixpkgs.nixlore.dev>
In-Reply-To: <457703.rc2666594501@nixpkgs.nixlore.dev>
References: <457703@nixpkgs.nixlore.dev> <457703.rc2666594501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457703#discussion_r2670607697
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coreutils/package.nix b/pkgs/by-name/co/coreutils/package.nix
> @@ -34,6 +34,7 @@
>  
>  assert aclSupport -> acl != null;
>  assert selinuxSupport -> libselinux != null && libsepol != null;
> +assert stdenv.hostPlatform.isDarwin -> singleBinary == false; # https://debbugs.gnu.org/cgi/bugreport.cgi?bug=79714

Perhaps not a show-stopper, but IMO it *is* broken (and this bug cost me hours of debugging), and letting people build something with runtime bugs seems not ideal.

Since removing the assert would be an eval change that could be done against master, I think we should see if there is any strong feedback that it should be removed before allowing buggy behavior. The point of singleBinary is almost entirely space-savings, but enabling singleBinary only reduces the size of coreutils-full by ~8.7 MiB. On Darwin where there is no such thing as a “minimal” system as the base system is 21 GiB these days, this is, IMO, inconsequential.

That said, I agree it is not necessary, and would rather forego it than the patch entirely.
