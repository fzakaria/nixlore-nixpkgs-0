From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ejabberd:_26.02_=E2=86=92_26.04?=
Date: Mon, 30 Mar 2026 10:55:41 +0000
Message-ID: <504293.c4154089933@nixpkgs.nixlore.dev>
In-Reply-To: <504293@nixpkgs.nixlore.dev>
References: <504293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504293#issuecomment-4154089933
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we won’t know about breakage until runtime where we don’t match their hashes

I tested the patch I posted above with this:

```patch
diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
index 3ec1606bf4af..160967eed12e 100644
--- a/pkgs/by-name/ej/ejabberd/package.nix
+++ b/pkgs/by-name/ej/ejabberd/package.nix
@@ -140,8 +140,8 @@ let
 
   invitePageDeps = {
     jquery = fetchurl {
-      url = "https://code.jquery.com/jquery-4.0.0.min.js";
-      sha256 = "39a546ea9ad97f8bfaf5d3e0e8f8556adb415e470e59007ada9759dce472adaa";
+      url = "https://code.jquery.com/jquery-3.0.0.min.js";
+      sha256 = "266bcea0bb58b26aa5b16c5aee60d22ccc1ae9d67daeb21db6bad56119c3447d";
     };
     bootstrap = fetchurl {
       url = "https://github.com/twbs/bootstrap/releases/download/v5.3.8/bootstrap-5.3.8-dist.zip";
```

And it totally noticed the checksum mismatch:

```
ejabberd> tools/dl_invites_page_deps.sh priv/mod_invites/static
ejabberd> /tmp/jquery.DGdCBgFFs: FAILED
ejabberd> sha256sum: WARNING: 1 computed checksum did NOT match
ejabberd> checksum failed: /tmp/jquery.DGdCBgFFs (does not match 39a546ea9ad97f8bfaf5d3e0e8f8556adb415e470e59007ada9759dce472adaa)
ejabberd> make: *** [Makefile:236: priv/mod_invites/static/bootstrap/] Error 1
error: Cannot build '/nix/store/6k7852y0q84114cysr2y9yn303ikyvam-ejabberd-26.03.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/m43g3j8rw651rv85hvi250x134zy6y3n-ejabberd-26.03
```

I only changed `curl` to `cp`, I didn't delete the checksum logic.
