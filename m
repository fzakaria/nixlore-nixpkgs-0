From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.vectorchord: fix forced system libraries
Date: Fri, 16 Oct 2026 07:14:34 +0000
Message-ID: <574739.patch.4fc5fb63a3d6@nixpkgs.nixlore.dev>
In-Reply-To: <574739@nixpkgs.nixlore.dev>
References: <574739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574739/commits/4fc5fb63a3d61ebe3cc789bcb393879c016d5329
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/sql/postgresql/ext/vectorchord/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix b/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
index 31c8ea50ed76..8efae93bc1cc 100644
--- a/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
+++ b/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
@@ -8,6 +8,8 @@
   postgresqlTestExtension,
   rustc,
   stdenv,
+  pkg-config,
+  sqlite,
 }:
 buildPgrxExtension (finalAttrs: {
   inherit postgresql;
@@ -25,6 +27,14 @@ buildPgrxExtension (finalAttrs: {
 
   cargoHash = "sha256-IXOCzKJArNOcb/2TcJbLz1XdCquUpyF/cLHYU5vmlko=";
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    sqlite
+  ];
+
   patches =
     lib.optionals (lib.versionOlder rustc.llvm.version "22.0.0" && stdenv.hostPlatform.isx86_64)
       [
