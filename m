From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clipman: set version
Date: Sat, 07 Nov 2026 00:50:06 +0000
Message-ID: <584222.patch.ed4d6659deca@nixpkgs.nixlore.dev>
In-Reply-To: <584222@nixpkgs.nixlore.dev>
References: <584222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584222/commits/ed4d6659deca54b7e36bfe5aa88f00b6eea7ae89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clipman/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/cl/clipman/package.nix b/pkgs/by-name/cl/clipman/package.nix
index a30338525666..0d43e82491a2 100644
--- a/pkgs/by-name/cl/clipman/package.nix
+++ b/pkgs/by-name/cl/clipman/package.nix
@@ -20,6 +20,13 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-H/a5n396U0+guxj/bTGf6R1LkPtGV0YnX7ETdC+pDTo=";
 
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "main.version=${finalAttrs.version}"
+  ];
+
   outputs = [
     "out"
     "man"
