From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdfding: fix package version
Date: Mon, 20 Jul 2026 10:46:49 +0000
Message-ID: <543805.patch.a5d3bb2ef771@nixpkgs.nixlore.dev>
In-Reply-To: <543805@nixpkgs.nixlore.dev>
References: <543805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543805/commits/a5d3bb2ef7715c29dca6c8d135b8a3dbedcb6209
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 0e34747beca768cfef57c4c24c98d656137f4a06)
---
 pkgs/by-name/pd/pdfding/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
index 654153ee2f7c..14be17f12abe 100644
--- a/pkgs/by-name/pd/pdfding/package.nix
+++ b/pkgs/by-name/pd/pdfding/package.nix
@@ -24,9 +24,10 @@ python.pkgs.buildPythonPackage (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
-  # remove supervisor from dependencies
+  # remove supervisor from dependencies and fix version
   postPatch = ''
     sed -i 's/supervisor.*$//' pyproject.toml
+    sed -i 's/^version = .*$/version = "${finalAttrs.version}"/' pyproject.toml
   '';
 
   dependencies =
