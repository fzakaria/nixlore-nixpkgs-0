From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: remove xcbuild build time dependency, part 2
Date: Sun, 26 Apr 2026 08:09:47 +0000
Message-ID: <513342.rc3143191484@nixpkgs.nixlore.dev>
In-Reply-To: <513342.rc3143133662@nixpkgs.nixlore.dev>
References: <513342@nixpkgs.nixlore.dev> <513342.rc3143133662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513342#discussion_r3143191484
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/mac.nix b/pkgs/tools/security/pinentry/mac.nix
> @@ -40,16 +37,16 @@ stdenv.mkDerivation rec {
>      chmod -R u+w macosx/*.nib
>      # pinentry_mac requires updated macros to correctly detect v2 API support in libassuan 3.x.
>      cp '${lib.getDev libassuan}/share/aclocal/libassuan.m4' m4/libassuan.m4
> +    substituteInPlace macosx/copyInfoPlist.sh \
> +      --replace-fail "/usr/libexec/PlistBuddy" "PlistBuddy"

Sure, we may as well be more explicit.
