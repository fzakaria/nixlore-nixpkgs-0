From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meshcentral: make reproducible
Date: Sun, 21 Dec 2025 18:17:56 +0000
Message-ID: <473046.patch.232fe85fd401@nixpkgs.nixlore.dev>
In-Reply-To: <473046@nixpkgs.nixlore.dev>
References: <473046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473046/commits/232fe85fd401250e480f5781cea407fc38061ca2
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #472246

While there's a refactoring of the package ongoing (#460508), the fix is
trivial enough.
---
 pkgs/tools/admin/meshcentral/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/admin/meshcentral/default.nix b/pkgs/tools/admin/meshcentral/default.nix
index cec69a3cc4fa..61da02c2bfcf 100644
--- a/pkgs/tools/admin/meshcentral/default.nix
+++ b/pkgs/tools/admin/meshcentral/default.nix
@@ -41,6 +41,8 @@ yarn2nix-moretea.mkYarnPackage {
     ln -s $out/libexec/meshcentral/deps/meshcentral/meshcentral.js $out/bin/meshcentral
   '';
 
+  doDist = false;
+
   publishBinsFor = [ ];
 
   passthru.updateScript = ./update.sh;
