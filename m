From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] [26.05] coder: add knownVulnerabilities for stable release
Date: Fri, 27 Nov 2026 16:01:37 +0000
Message-ID: <594240.patch.ceb573bab3a9@nixpkgs.nixlore.dev>
In-Reply-To: <594240@nixpkgs.nixlore.dev>
References: <594240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594240/commits/ceb573bab3a9e6181ec78f087215375281230694
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coder/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/coder/package.nix b/pkgs/by-name/co/coder/package.nix
index 1e739feacadb..dddbc75a977e 100644
--- a/pkgs/by-name/co/coder/package.nix
+++ b/pkgs/by-name/co/coder/package.nix
@@ -105,6 +105,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       ghuntley
       kylecarbs
     ];
+    knownVulnerabilities = lib.optionals (lib.versionOlder finalAttrs.version "2.29.27") [
+      "CVE-2026-137547: database password exposure via API errors"
+    ];
   };
 
   passthru = {
