From: "Bruno Bigras" <24027+bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veilid: fix build with system sqlite
Date: Thu, 12 Nov 2026 05:14:32 +0000
Message-ID: <587025.patch.a95a15da58e0@nixpkgs.nixlore.dev>
In-Reply-To: <587025@nixpkgs.nixlore.dev>
References: <587025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587025/commits/a95a15da58e0fbe6625d57c087a653a9aa851025
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/veilid/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ve/veilid/package.nix b/pkgs/by-name/ve/veilid/package.nix
index a410439c4ede..a5643de818ff 100644
--- a/pkgs/by-name/ve/veilid/package.nix
+++ b/pkgs/by-name/ve/veilid/package.nix
@@ -5,6 +5,7 @@
   protobuf,
   capnproto,
   cmake,
+  sqlite,
   testers,
   veilid,
   gitUpdater,
@@ -29,6 +30,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     protobuf
   ];
 
+  buildInputs = [
+    sqlite
+  ];
+
   cargoBuildFlags = [
     "--workspace"
   ];
