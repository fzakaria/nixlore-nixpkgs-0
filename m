From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bork: fix build
Date: Mon, 25 Aug 2025 19:55:37 +0000
Message-ID: <436870.patch.71df0dfb9369@nixpkgs.nixlore.dev>
In-Reply-To: <436870@nixpkgs.nixlore.dev>
References: <436870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436870/commits/71df0dfb93694b4a0d754133b977913dda9ac441
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `bork` build broke when `build` [updated], so this commit un-borks `bork` by relaxing the build requirement on `build`.

Yes, I do think I'm clever, why do you ask?

[updated]: e1338b72675e
---
 pkgs/development/python-modules/bork/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/bork/default.nix b/pkgs/development/python-modules/bork/default.nix
index 83a8c6ccc59f..44060463c25f 100644
--- a/pkgs/development/python-modules/bork/default.nix
+++ b/pkgs/development/python-modules/bork/default.nix
@@ -34,6 +34,7 @@ buildPythonPackage rec {
   ];
 
   pythonRelaxDeps = [
+    "build"
     "packaging"
     "urllib3"
   ];
