From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comet-gog: use system sqlite
Date: Thu, 29 Oct 2026 16:41:09 +0000
Message-ID: <580586.patch.b4574b5fa845@nixpkgs.nixlore.dev>
In-Reply-To: <580586@nixpkgs.nixlore.dev>
References: <580586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580586/commits/b4574b5fa84576bf23717dac8aa6e48987c768ed
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comet-gog/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/comet-gog/package.nix b/pkgs/by-name/co/comet-gog/package.nix
index 3965c2059584..1daf2a2e1607 100644
--- a/pkgs/by-name/co/comet-gog/package.nix
+++ b/pkgs/by-name/co/comet-gog/package.nix
@@ -6,6 +6,7 @@
   rustPlatform,
   fetchFromGitHub,
   protobuf,
+  sqlite,
 
   meson,
   ninja,
@@ -52,6 +53,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ protobuf ];
 
+  buildInputs = [ sqlite ];
+
   passthru.dummy-service = stdenv.mkDerivation {
     pname = "galaxy-dummy-service";
     inherit (finalAttrs) version src;
