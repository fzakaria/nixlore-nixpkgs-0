From: "Max" <max@dyren.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: 1.144.0 -> 1.145.2
Date: Mon, 09 Nov 2026 09:41:47 +0000
Message-ID: <585343.patch.8cc7fdfe8214@nixpkgs.nixlore.dev>
In-Reply-To: <585343@nixpkgs.nixlore.dev>
References: <585343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585343/commits/8cc7fdfe8214f084a91dbdfa028e066f8f82f9bf
X-GitHub-Login: Max-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscode.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 5a9882f9f1e9..2cd2c3d89946 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -34,16 +34,16 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-F7cqfm9ApbXc6YUPEO6hPOc0pjBStn+gIcwB5xWtTPE=";
-      aarch64-linux = "sha256-wXWPIUTGiylfsqNUPpO8A6uZ+OpxXP0FYDdwkqug8Zg=";
-      aarch64-darwin = "sha256-zyoh28sjxCE7kSQ+PN03GX6RafkFZSWHET8WMp/JK4c=";
-      armv7l-linux = "sha256-NX8yU3IjxzVVjPvIJWT0cKAuVYDF9eX2FLPsJQ9YsvI=";
+      x86_64-linux = "sha256-OwEoZjn6Am/YYJRLgR1Bj3uTvF3ER9nmB7DNE3fPuqI=";
+      aarch64-linux = "sha256-YmAxfsbjm9r8EcRAKwA6wDefLlWVG3v4l9w1eJThJvQ=";
+      aarch64-darwin = "sha256-UYOHVWztTjrYmNBi/vKV+4o2O36E2ZmqdIYuuP5ziiE=";
+      armv7l-linux = "sha256-BmgfiZcVg4EPdT0mdFHtnveXaaRdmEW0lvIWZS9dUyM=";
     }
     .${system} or throwSystem;
 
   # Please backport all compatible updates to the stable release.
   # This is important for the extension ecosystem.
-  version = "1.144.0";
+  version = "1.145.2";
 
   # The update server (update.code.visualstudio.com) expects the version path
   # segment in X.Y.Z form, so we normalize X.Y to X.Y.0 (e.g. "1.110" → "1.110.0").
@@ -51,7 +51,7 @@ let
   downloadVersion = lib.versions.pad 3 version;
 
   # This is used for VS Code - Remote SSH test
-  rev = "2c33b50b16c472efe58357d1d2a8a5414bc23fbf";
+  rev = "c4453f8ea430795f941c1b2ff6c9321135a74a02";
 in
 buildVscode {
   pname = "vscode" + lib.optionalString isInsiders "-insiders";
@@ -84,7 +84,7 @@ buildVscode {
     src = fetchurl {
       name = "vscode-server-${rev}.tar.gz";
       url = "https://update.code.visualstudio.com/commit:${rev}/server-linux-x64/stable";
-      hash = "sha256-ZacT2Vu1mDEK2G202uoo+cP5aHtZ7p5Xs+cGCoEL+RY=";
+      hash = "sha256-hqZOB/JcJeUuDXAtnV+tSSfMqGOA9VKD9O+H6Hdy8MM=";
     };
     stdenv = stdenvNoCC;
   };
