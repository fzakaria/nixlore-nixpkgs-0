From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prefetch-yarn-deps: set pname and version
Date: Tue, 03 Feb 2026 23:56:51 +0000
Message-ID: <486761.patch.f1c064f1c222@nixpkgs.nixlore.dev>
In-Reply-To: <486761@nixpkgs.nixlore.dev>
References: <486761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486761/commits/f1c064f1c222b5746e114ca9944a6e2806c24ad4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/fetch-yarn-deps/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
index 67ee1bb1ef09..20f25cc411f2 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -30,7 +30,8 @@ let
 in
 {
   prefetch-yarn-deps = stdenv.mkDerivation {
-    name = "prefetch-yarn-deps";
+    pname = "prefetch-yarn-deps";
+    inherit (lib.trivial) version;
 
     dontUnpack = true;
     dontBuild = true;
