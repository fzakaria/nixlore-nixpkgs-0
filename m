From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mihomo-tui: fix build with system aws-lc
Date: Tue, 10 Nov 2026 19:53:12 +0000
Message-ID: <586347.patch.61732f390b44@nixpkgs.nixlore.dev>
In-Reply-To: <586347@nixpkgs.nixlore.dev>
References: <586347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586347/commits/61732f390b44e93351597e296e76a6835098bee3
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-tui/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mi/mihomo-tui/package.nix b/pkgs/by-name/mi/mihomo-tui/package.nix
index 7e69a66a7b13..8c86df997ea3 100644
--- a/pkgs/by-name/mi/mihomo-tui/package.nix
+++ b/pkgs/by-name/mi/mihomo-tui/package.nix
@@ -1,5 +1,7 @@
 {
   lib,
+  aws-lc,
+  pkg-config,
   rustPlatform,
   fetchFromGitHub,
   cacert,
@@ -22,6 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-wHuf+dlqAsD63gJH44w6r3+sPMJdFYxSReuqW8NCyng=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ aws-lc ];
+
   env = {
     # nixpkgs adds target-specific rustflags, which take precedence over
     # the build.rustflags in the upstream .cargo/config.toml.
