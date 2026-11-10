From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asphalt: fix build with system zstd
Date: Tue, 10 Nov 2026 16:02:54 +0000
Message-ID: <586206.patch.980d9542a703@nixpkgs.nixlore.dev>
In-Reply-To: <586206@nixpkgs.nixlore.dev>
References: <586206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586206/commits/980d9542a7033fd4274d4eab3456a8febb3b8413
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asphalt/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/as/asphalt/package.nix b/pkgs/by-name/as/asphalt/package.nix
index e3703eb518e7..c472f075b60d 100644
--- a/pkgs/by-name/as/asphalt/package.nix
+++ b/pkgs/by-name/as/asphalt/package.nix
@@ -5,6 +5,8 @@
   cacert,
   versionCheckHook,
   nix-update-script,
+  pkg-config,
+  zstd,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "asphalt";
@@ -21,6 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-R4pNHy/4BmmbKzuYWM31Iih626AL46lLe1BY3d57FZI=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ zstd ];
+
   # reqwest/rustls refuses to build a client without a CA bundle.
   nativeCheckInputs = [ cacert ];
 
