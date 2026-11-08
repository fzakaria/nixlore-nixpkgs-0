From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sozu: use system jemalloc
Date: Sun, 08 Nov 2026 12:58:23 +0000
Message-ID: <584940.patch.abc9501aa5db@nixpkgs.nixlore.dev>
In-Reply-To: <584940@nixpkgs.nixlore.dev>
References: <584940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584940/commits/abc9501aa5db8ba740107732297d7ffb147fd1c6
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/so/sozu/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/so/sozu/package.nix b/pkgs/by-name/so/sozu/package.nix
index 6e999b65c323..3ea89390d191 100644
--- a/pkgs/by-name/so/sozu/package.nix
+++ b/pkgs/by-name/so/sozu/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   fetchpatch2,
   protobuf,
+  rust-jemalloc-sys,
   nix-update-script,
   testers,
   sozu,
@@ -33,6 +34,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ protobuf ];
 
+  buildInputs = [ rust-jemalloc-sys ];
+
   doCheck = false;
 
   passthru = {
