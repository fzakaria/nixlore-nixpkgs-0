From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-web: use explicit default values, remove override in all-packages.nix
Date: Wed, 28 Jan 2026 00:43:19 +0000
Message-ID: <484588.patch.61fb3c6163bd@nixpkgs.nixlore.dev>
In-Reply-To: <484588@nixpkgs.nixlore.dev>
References: <484588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484588/commits/61fb3c6163bde5be458c97cd735ed344ea2b1fd2
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/element-web/package.nix | 3 ++-
 pkgs/top-level/all-packages.nix         | 4 ----
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/el/element-web/package.nix b/pkgs/by-name/el/element-web/package.nix
index a5dbaf77b7b4..a469750f50dd 100644
--- a/pkgs/by-name/el/element-web/package.nix
+++ b/pkgs/by-name/el/element-web/package.nix
@@ -3,7 +3,8 @@
   stdenv,
   jq,
   element-web-unwrapped,
-  conf ? { },
+  config,
+  conf ? config.element-web.conf or { },
 }:
 
 if (conf == { }) then
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ab11ab15070..a303c2f695f6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1796,10 +1796,6 @@ with pkgs;
 
   easyocr = with python3.pkgs; toPythonApplication easyocr;
 
-  element-web = callPackage ../by-name/el/element-web/package.nix {
-    conf = config.element-web.conf or { };
-  };
-
   espanso-wayland = espanso.override {
     x11Support = false;
     waylandSupport = !stdenv.hostPlatform.isDarwin;
