From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup-yarn-lock: set pname and version
Date: Tue, 03 Feb 2026 23:56:52 +0000
Message-ID: <486761.patch.f211cad9d9d5@nixpkgs.nixlore.dev>
In-Reply-To: <486761@nixpkgs.nixlore.dev>
References: <486761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486761/commits/f211cad9d9d51b9360cbe5444539dbca6f1607c5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/fetch-yarn-deps/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
index 20f25cc411f2..e1ae8203cd59 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -67,7 +67,8 @@ in
   };
 
   fixup-yarn-lock = stdenv.mkDerivation {
-    name = "fixup-yarn-lock";
+    pname = "fixup-yarn-lock";
+    inherit (lib.trivial) version;
 
     dontUnpack = true;
     dontBuild = true;
