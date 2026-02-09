From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/51] lorri: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:41:43 +0000
Message-ID: <488870.patch.5876c2225f1d@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/5876c2225f1d7ce3de876cd8f9b47b5c3bab4a1d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lorri/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/lorri/package.nix b/pkgs/by-name/lo/lorri/package.nix
index afe3b15874c9..277ee74bfd3b 100644
--- a/pkgs/by-name/lo/lorri/package.nix
+++ b/pkgs/by-name/lo/lorri/package.nix
@@ -37,8 +37,10 @@ in
   inherit cargoHash;
   doCheck = false;
 
-  BUILD_REV_COUNT = src.revCount or 1;
-  RUN_TIME_CLOSURE = pkgs.callPackage ./runtime.nix { };
+  env = {
+    BUILD_REV_COUNT = src.revCount or 1;
+    RUN_TIME_CLOSURE = pkgs.callPackage ./runtime.nix { };
+  };
 
   nativeBuildInputs = [ rustPackages.rustfmt ];
 
