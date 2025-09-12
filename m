From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: docker-runc
Date: Fri, 12 Sep 2025 13:22:21 +0000
Message-ID: <442275.c3285286810@nixpkgs.nixlore.dev>
In-Reply-To: <442275@nixpkgs.nixlore.dev>
References: <442275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442275#issuecomment-3285286810
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol 
```
diff --git a/pkgs/by-name/ru/runc/package.nix b/pkgs/by-name/ru/runc/package.nix
index 70de30901194..d58662f552bf 100644
--- a/pkgs/by-name/ru/runc/package.nix
+++ b/pkgs/by-name/ru/runc/package.nix
@@ -10,6 +10,7 @@
   libseccomp,
   libselinux,
   runtimeShell,
+  buildPackages,
   makeWrapper,
   nixosTests,
 }:
@@ -47,7 +48,7 @@ buildGoModule rec {
 
   makeFlags = [
     "BUILDTAGS+=seccomp"
-    "SHELL=${runtimeShell}"
+    "SHELL=${buildPackages.runtimeShell}"
   ];
```
Obviously fix it.
But I have no idea, if this `$SHELL` used only in build process, and didn't break anything else.

PS I remembering, that I fix something like that in past
