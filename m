From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acorns: 1.2.2 -> 1.3.2
Date: Thu, 19 Nov 2026 23:18:40 +0000
Message-ID: <590657.patch.2afb2cedb1a3@nixpkgs.nixlore.dev>
In-Reply-To: <590657@nixpkgs.nixlore.dev>
References: <590657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590657/commits/2afb2cedb1a3f47f450e9ef3b6b897ffe946eaa8
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT 6.2 Sol)
---
 pkgs/by-name/ac/acorns/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ac/acorns/package.nix b/pkgs/by-name/ac/acorns/package.nix
index 5fdc747c3f4c..02921eb17729 100644
--- a/pkgs/by-name/ac/acorns/package.nix
+++ b/pkgs/by-name/ac/acorns/package.nix
@@ -9,21 +9,23 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "acorns";
-  version = "1.2.2";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
     owner = "redhat-documentation";
     repo = "acorns";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TqLfEiq4FYrc88aJK047n+pjMNkz7/H9AQZ6wxb1dI0=";
+    hash = "sha256-f8JEySpICsek4P05DbA605VFM84Bede0R4XlFPGsIOA=";
   };
 
-  cargoHash = "sha256-q+XDKVNH1FLggfHlThck3yGDyFL9N7vHlj5cxPCnkdU=";
+  cargoHash = "sha256-n5zhRw795RS+KPU8haa4PtdSxXOM0sfxmPTqcfcvDQw=";
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ openssl ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Generate an AsciiDoc release notes document from tracking tickets";
     homepage = "https://redhat-documentation.github.io/acorns/";
