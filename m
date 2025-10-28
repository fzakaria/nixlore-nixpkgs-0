From: =?utf-8?q?Justin_Lex-Hammarskj=C3=B6ld?= <noreply@jlh.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s: use correct package for user namespace support
Date: Tue, 28 Oct 2025 20:18:25 +0000
Message-ID: <456568.patch.340e3777090b@nixpkgs.nixlore.dev>
In-Reply-To: <456568@nixpkgs.nixlore.dev>
References: <456568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456568/commits/340e3777090bbbb419b3999cfda9d14c1fcb415b
X-GitHub-Login: JustinLex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/k3s/builder.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index aa4814fc3d3c..2e002dd47777 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -68,7 +68,7 @@ lib:
   socat,
   sqlite,
   stdenv,
-  su,
+  shadow,
   systemdMinimal,
   util-linuxMinimal,
   yq-go,
@@ -373,7 +373,7 @@ buildGoModule (finalAttrs: {
     conntrack-tools
     runc
     bash
-    su
+    shadow # kubelet wants 'getsubids' when using user namespaces
   ];
 
   k3sKillallDeps = [
