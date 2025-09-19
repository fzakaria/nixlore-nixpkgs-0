From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxml2: 2.14.5 -> 2.14.6
Date: Fri, 19 Sep 2025 16:01:22 +0000
Message-ID: <444384.patch.8b1c8c403846@nixpkgs.nixlore.dev>
In-Reply-To: <444384@nixpkgs.nixlore.dev>
References: <444384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444384/commits/8b1c8c403846d3858990a23f4a3224d0981c1a8e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rel notes: https://gitlab.gnome.org/GNOME/libxml2/-/releases/v2.14.6

Security:
- regexp: Avoid integer overflow and OOB array access
- tree: Guard against atype corruption

This is deliberately only 2.14.6 and not 2.15.0.
The 2.15.x update will need some extra care to not break things.
---
 pkgs/development/libraries/libxml2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index 52889102febc..08c1cbe5fd03 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -43,13 +43,13 @@ let
       };
     };
     libxml2 = callPackage ./common.nix {
-      version = "2.14.5";
+      version = "2.14.6";
       src = fetchFromGitLab {
         domain = "gitlab.gnome.org";
         owner = "GNOME";
         repo = "libxml2";
         tag = "v${packages.libxml2.version}";
-        hash = "sha256-vxKlw8Kz+fgUP6bhWG2+4346WJVzqG0QvPG/BT7RftQ=";
+        hash = "sha256-EIcNL5B/o74hyc1N+ShrlKsPL5tHhiGgkCR1D7FcDjw=";
       };
       extraMeta = {
         maintainers = with lib.maintainers; [
