From: "unixpariah" <100892812+unixpariah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sccache: add distributed features (dist-client, dist-server)
Date: Tue, 12 Aug 2025 18:07:06 +0000
Message-ID: <433155.patch.b9e3822cf143@nixpkgs.nixlore.dev>
In-Reply-To: <433155@nixpkgs.nixlore.dev>
References: <433155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433155/commits/b9e3822cf143cc4a34af3d7d4b2f102027695dfe
X-GitHub-Login: r0chd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sccache/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
index a84126411ace..5bec7dd7043b 100644
--- a/pkgs/by-name/sc/sccache/package.nix
+++ b/pkgs/by-name/sc/sccache/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   pkg-config,
   openssl,
+  distributed ? false,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -19,6 +20,11 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-1kfKBN4uRbU5LjbC0cLgMqoGnOSEAdC0S7EzXlfaDPo=";
 
+  buildFeatures = lib.optionals distributed [
+    "dist-client"
+    "dist-server"
+  ];
+
   nativeBuildInputs = [
     pkg-config
   ];
