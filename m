From: "Benedikt Rips" <benedikt.rips@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davmail: enable its internal browser
Date: Fri, 15 Aug 2025 04:06:33 +0000
Message-ID: <433883.patch.a0c979de3d72@nixpkgs.nixlore.dev>
In-Reply-To: <433883@nixpkgs.nixlore.dev>
References: <433883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433883/commits/a0c979de3d7280c4115c578afca6a3c60eb7a7df
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The internal browser relies on JavaFX. Since the latter is not included
by default, we have to enable it explicitly.
---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d659083ebca..796b4ba3ee84 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6255,7 +6255,8 @@ with pkgs;
   jpm = callPackage ../development/interpreters/janet/jpm.nix { };
 
   davmail = callPackage ../applications/networking/davmail {
-    zulu = zulu11;
+    jre = jdk11.override { enableJavaFX = true; };
+    zulu = zulu11.override { enableJavaFX = true; };
   };
 
   lambda-lisp-blc = lambda-lisp;
