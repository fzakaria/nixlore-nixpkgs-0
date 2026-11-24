From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.micromega-plugin: 1.1.1 -> 1.1.2
Date: Tue, 24 Nov 2026 09:33:17 +0000
Message-ID: <592507.patch.38eb6148c801@nixpkgs.nixlore.dev>
In-Reply-To: <592507@nixpkgs.nixlore.dev>
References: <592507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592507/commits/38eb6148c801f14b1c9baa0d560febf5b1e93faa
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/micromega-plugin/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocq-modules/micromega-plugin/default.nix b/pkgs/development/rocq-modules/micromega-plugin/default.nix
index 9dd0c0ebee5c..4e16cfa29310 100644
--- a/pkgs/development/rocq-modules/micromega-plugin/default.nix
+++ b/pkgs/development/rocq-modules/micromega-plugin/default.nix
@@ -15,11 +15,13 @@ mkRocqDerivation {
     in
     with lib.versions;
     lib.switch rocq-core.rocq-version [
+      (case (range "9.0" "9.3") "1.1.2")
       (case (range "9.0" "9.3") "1.1.1")
       (case (range "9.0" "9.2") "1.1.0")
     ] null;
 
   release = {
+    "1.1.2".hash = "sha256-S8sdp4hgW/YoTLC46saQubUr0KBUjaDjxIXxB5XAcPE=";
     "1.1.1".hash = "sha256-TIUbrMRoPkLx3QcBGTAEdnzqt4HcKOHaQwJWUtBXUQA=";
     "1.1.0".hash = "sha256-CWMbGErC5bu20Yu9eskgslLkzmSof6klNlOYEkQjUjc=";
   };
