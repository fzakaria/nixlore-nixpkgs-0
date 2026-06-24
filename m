From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] quickmem: Add updateScript
Date: Wed, 24 Jun 2026 19:15:17 +0000
Message-ID: <535045.patch.910447c01ecb@nixpkgs.nixlore.dev>
In-Reply-To: <535045@nixpkgs.nixlore.dev>
References: <535045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535045/commits/910447c01ecb0c92007d989f8a8879952f26d062
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quickmem/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/qu/quickmem/package.nix b/pkgs/by-name/qu/quickmem/package.nix
index c1fe172c22d1..dc1332b24ad0 100644
--- a/pkgs/by-name/qu/quickmem/package.nix
+++ b/pkgs/by-name/qu/quickmem/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   cmake,
   doxygen,
+  gitUpdater,
   graphviz,
   arpa2common,
   arpa2cm,
@@ -33,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
   meta = {
     description = "Memory pooling for ARPA2 projects";
     homepage = "https://gitlab.com/arpa2/Quick-MEM/";
