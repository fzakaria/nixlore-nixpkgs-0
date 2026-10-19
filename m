From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored OpenSSL libraries
Date: Mon, 19 Oct 2026 15:46:44 +0000
Message-ID: <570550.c6271245239@nixpkgs.nixlore.dev>
In-Reply-To: <570550@nixpkgs.nixlore.dev>
References: <570550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570550#issuecomment-6271245239
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

koreader does some funky stuff.
https://github.com/NixOS/nixpkgs/blob/fe13242281a67641c0102cdb1087f0ebe586c7df/pkgs/by-name/ko/koreader/package.nix#L96-L97

It has both `libcrypto.so.1.1`, which is openssl, and `libcrypto.so.57` which is libressl, see https://github.com/koreader/koreader-base/tree/master/thirdparty/libressl

That libressl is vendored: we have a repackaged deb. cc @liberodark @contrun 

Really we should have a full source build instead, with devendored dependencies. Short of that, fix the symlink to replace the shared object with real `libressl` from nixpkgs now that upstream changed the path under which they expect their `libcrypto.so`.
