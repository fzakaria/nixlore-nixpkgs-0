From: "daschinmoy21" <daschinmoyy21@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] winboat: unpin buildGo125Module
Date: Tue, 07 Apr 2026 16:17:55 +0000
Message-ID: <507647.patch.aef897c4c8b9@nixpkgs.nixlore.dev>
In-Reply-To: <507647@nixpkgs.nixlore.dev>
References: <507647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507647/commits/aef897c4c8b912d4c52b806b8ae76cfb5d9c9ac5
X-GitHub-Login: daschinmoy21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/winboat/guest-server.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/winboat/guest-server.nix b/pkgs/by-name/wi/winboat/guest-server.nix
index 9413eeaff72e..fbe0f6b612c5 100644
--- a/pkgs/by-name/wi/winboat/guest-server.nix
+++ b/pkgs/by-name/wi/winboat/guest-server.nix
@@ -1,10 +1,18 @@
 {
   lib,
-  buildGo125Module,
+  buildGoModule,
+  buildPackages,
   winboat,
 }:
 
-buildGo125Module {
+let
+  go = buildPackages.go.overrideAttrs (previousAttrs: {
+    env = previousAttrs.env // {
+      CGO_ENABLED = 0;
+    };
+  });
+in
+buildGoModule.override { inherit go; } {
   inherit (winboat) version src;
   modRoot = "guest_server";
   pname = "winboat-guest-server";
