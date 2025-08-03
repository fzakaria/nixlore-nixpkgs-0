From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed-odyssey-materials-helper: 2.199 -> 2.216
Date: Sun, 03 Aug 2025 14:17:04 +0000
Message-ID: <430627.r3082195945@nixpkgs.nixlore.dev>
In-Reply-To: <430627@nixpkgs.nixlore.dev>
References: <430627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430627#pullrequestreview-3082195945
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

So because of this PR I looked into why the automatic update seem to have failed. I'm guessing the update script failed for you too?

I've come up with the below patch, which seems to fix it, can you include it in this PR?
```diff
diff --git a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
index 3af3d8a97c6c..15e696bd4483 100644
--- a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
+++ b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
@@ -124,8 +124,8 @@ stdenv.mkDerivation rec {
   gradleUpdateScript = ''
     runHook preBuild

-    gradle application:nixDownloadDeps -Dos.family=linux -Dos.arch=amd64
-    gradle application:nixDownloadDeps -Dos.family=linux -Dos.arch=aarch64
+    gradle nixDownloadDeps -Dos.family=linux -Dos.arch=amd64
+    gradle nixDownloadDeps -Dos.family=linux -Dos.arch=aarch64
   '';

   passthru.updateScript = writeScript "update-ed-odyssey-materials-helper" ''

```
