From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages_8_15.aac-tactics: restore `8.15.1` version reference
Date: Thu, 30 Jul 2026 17:30:37 +0000
Message-ID: <547466.patch.7665ddbca049@nixpkgs.nixlore.dev>
In-Reply-To: <547466@nixpkgs.nixlore.dev>
References: <547466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547466/commits/7665ddbca0493fc23aedee9038146056f8434751
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the evail fails as:

    $ nix build --no-link -f. coqPackages_8_15.aac-tactics.src
    error:
       error: Failed to open archive (Source threw exception: error: unable to download 'https://github.com/rocq-community/aac-tactics/archive/8.15.0.tar.gz': HTTP error 404

              response body:

              404: Not Found)
---
 pkgs/development/coq-modules/aac-tactics/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/aac-tactics/default.nix b/pkgs/development/coq-modules/aac-tactics/default.nix
index 4d27ac065a44..271e37ba0b81 100644
--- a/pkgs/development/coq-modules/aac-tactics/default.nix
+++ b/pkgs/development/coq-modules/aac-tactics/default.nix
@@ -44,7 +44,7 @@ mkCoqDerivation {
       (case "8.18" "8.18.0")
       (case "8.17" "8.17.0")
       (case "8.16" "8.16.0")
-      (case "8.15" "8.15.0")
+      (case "8.15" "8.15.1")
       (case "8.14" "8.14.1")
       (case "8.13" "8.13.2")
       (case "8.12" "8.12.0")
