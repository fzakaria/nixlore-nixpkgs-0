From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vector: link against the system openssl
Date: Wed, 07 Oct 2026 16:19:29 +0000
Message-ID: <571397.patch.b6f08de23f10@nixpkgs.nixlore.dev>
In-Reply-To: <571397@nixpkgs.nixlore.dev>
References: <571397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571397/commits/b6f08de23f10f206ce6d1b9f75892c2f64193fd5
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stop Vector from using the vendored openssl. So we can benefit from
nixpkgs's security upgrades. And also not ship Vector with the c
compiler in the closure.

x86_64-linux closure size: 541.7 MiB -> 212.2 MiB.
---
 pkgs/by-name/ve/vector/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index 57d6f9303975..372840fa180b 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -77,6 +77,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     PROTOC = "${protobuf}/bin/protoc";
     RUSTONIG_SYSTEM_LIBONIG = true;
 
+    # upstream forces openssl/vendored
+    OPENSSL_NO_VENDOR = true;
+
     TZDIR = "${tzdata}/share/zoneinfo";
 
     # needed to dynamically link rdkafka
