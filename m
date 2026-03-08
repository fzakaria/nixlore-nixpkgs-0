From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf: add python3Packages.celery to passthru.tests
Date: Sun, 08 Mar 2026 17:52:09 +0000
Message-ID: <497972.patch.d724f2006065@nixpkgs.nixlore.dev>
In-Reply-To: <497972@nixpkgs.nixlore.dev>
References: <497972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497972/commits/d724f2006065b8a9383d5b8d857a3370513d38d1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index 3488b63b1cf2..8e9a3ff8782a 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -146,6 +146,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests = {
       pythonProtobuf = python3.pkgs.protobuf;
       inherit grpc;
+      inherit (python3.pkgs) celery;
+
       version = testers.testVersion { package = protobuf; };
     };
 
