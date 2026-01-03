From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] cups: 2.4.15 -> 2.4.16
Date: Sat, 03 Jan 2026 07:46:51 +0000
Message-ID: <468820.c3706869458@nixpkgs.nixlore.dev>
In-Reply-To: <468820@nixpkgs.nixlore.dev>
References: <468820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468820#issuecomment-3706869458
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it was gitFull. Qt6 builds fine. I worked around the gitFull bug with
```
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98cb9286e70e..96f36e0dc470 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1168,11 +1168,11 @@ with pkgs;
 
   # The full-featured Git.
   gitFull = git.override {
-    svnSupport = stdenv.buildPlatform == stdenv.hostPlatform;
+    #svnSupport = stdenv.buildPlatform == stdenv.hostPlatform;
     guiSupport = true;
-    sendEmailSupport = stdenv.buildPlatform == stdenv.hostPlatform;
+    #sendEmailSupport = stdenv.buildPlatform == stdenv.hostPlatform;
     withSsh = true;
-    withLibsecret = !stdenv.hostPlatform.isDarwin;
+    #withLibsecret = !stdenv.hostPlatform.isDarwin;
   };
 
   # Git with SVN support, but without GUI.
```
