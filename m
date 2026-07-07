From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/47] rPackages.RSQLite: fix build
Date: Tue, 07 Jul 2026 15:56:06 +0000
Message-ID: <539315.patch.052bce249394@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315/commits/052bce2493949ad7885f9173e1b8163ef4f3fa7d
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 182fb61463b8..75792e0e995c 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1969,6 +1969,10 @@ let
       patches = [ ./patches/trajeR.patch ];
     });
 
+    RSQLite = old.RSQLite.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
+
     arcpbf = old.arcpbf.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
