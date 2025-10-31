From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxml2: 2.15.0 -> 2.15.1
Date: Fri, 31 Oct 2025 16:08:23 +0000
Message-ID: <457291.patch.49b98b13f903@nixpkgs.nixlore.dev>
In-Reply-To: <457291@nixpkgs.nixlore.dev>
References: <457291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457291/commits/49b98b13f903ab5b311a270eef293033d027b9bc
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxml2/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index 8c4c1c653092..41d2b1f953f0 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -50,23 +50,14 @@ let
       };
     };
     libxml2 = callPackage ./common.nix {
-      version = "2.15.0";
+      version = "2.15.1";
       src = fetchFromGitLab {
         domain = "gitlab.gnome.org";
         owner = "GNOME";
         repo = "libxml2";
         tag = "v${packages.libxml2.version}";
-        hash = "sha256-jumHSiIMDzqG2hvPUdcBP8LsszcU+loOY+vqEh/0Yqo=";
+        hash = "sha256-FUfYMq5xT2i88JdIw9OtSofraUL3yjsyOVund+mfJKQ=";
       };
-      extraPatches = [
-        # Fixes a regression in attribute normalization.
-        # Also see https://www.postgresql.org/message-id/flat/0756AC61-FBA3-46E2-B3C2-19B58B65EBDC%2540yesql.se
-        # To be removed with 2.15.1.
-        (fetchpatch {
-          url = "https://gitlab.gnome.org/GNOME/libxml2/-/commit/da45a190f718e8e2f0e3d2a6325ffa23abc8b90c.patch";
-          hash = "sha256-wqmFszr7w1Lte12YR6Ug7Ng7fXABzizwUsJU1EhylgU=";
-        })
-      ];
       extraMeta = {
         maintainers = with lib.maintainers; [
           jtojnar
