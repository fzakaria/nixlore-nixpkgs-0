From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatterino: fix git commit display
Date: Sat, 23 Aug 2025 20:38:16 +0000
Message-ID: <435434.r3148908008@nixpkgs.nixlore.dev>
In-Reply-To: <435434@nixpkgs.nixlore.dev>
References: <435434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435434#pullrequestreview-3148908008
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I can't get githubs suggest feature to correctly work so here is a patch instead.
Small nit, but I would prefer this:
```diff
diff --git a/pkgs/by-name/ch/chatterino2/common.nix b/pkgs/by-name/ch/chatterino2/common.nix
index 5aa3cef5d3..3f45d34812 100644
--- a/pkgs/by-name/ch/chatterino2/common.nix
+++ b/pkgs/by-name/ch/chatterino2/common.nix
@@ -39,8 +39,9 @@
     ++ lib.optional enableAvifSupport libavif;
 
   preConfigure = ''
-    export GIT_HASH=`cat $src/GIT_HASH`
-    echo GIT_HASH=$GIT_HASH
+    if [[ -f "$src/GIT_HASH" ]]; then
+      export GIT_HASH="$(cat $src/GIT_HASH)"
+    fi
   '';
 
   cmakeFlags = [

```

Also, please squash and name your commits like described [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md)
