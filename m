From: "Boldi Koller" <boldi.koller@wtss.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dbvisualizer: Disable nixpkgs-update
Date: Thu, 16 Apr 2026 13:22:43 +0000
Message-ID: <510588.patch.d389a337cba8@nixpkgs.nixlore.dev>
In-Reply-To: <510588@nixpkgs.nixlore.dev>
References: <510588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510588/commits/d389a337cba834aa1977e6b5bca8f6cfa8f80e3f
X-GitHub-Login: boldikoller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbvisualizer/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/db/dbvisualizer/package.nix b/pkgs/by-name/db/dbvisualizer/package.nix
index 36cf72b5a7a8..c93af60e6840 100644
--- a/pkgs/by-name/db/dbvisualizer/package.nix
+++ b/pkgs/by-name/db/dbvisualizer/package.nix
@@ -8,6 +8,12 @@
   stdenv,
 }:
 
+# nixpkgs-update: no auto update
+# NOTE: Do not update to interim patch versions. The download URL will get shut
+# down after a while. Dbvisualizer discontinues download
+# URLs for all but the last patch version per minor version.
+# Example: v25.3.2 gets shut down after v25.3.3 gets released.
+
 let
   pname = "dbvisualizer";
 in
