From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] bloaty: add updateScript
Date: Tue, 10 Nov 2026 22:56:16 +0000
Message-ID: <586446.patch.29fa03dfc2b2@nixpkgs.nixlore.dev>
In-Reply-To: <586446@nixpkgs.nixlore.dev>
References: <586446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586446/commits/29fa03dfc2b293ae7ef0b4a06da252019ae31d5a
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version is <version>-unstable-<date> and src is pinned by rev, so the generic rewriter finds only the release version, which is not newer than the unstable version, and the bot skips the package. nix-update with --version=branch moves to the newest commit. No derivation changes.

Assisted-by: Claude Code
---
 pkgs/by-name/bl/bloaty/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bl/bloaty/package.nix b/pkgs/by-name/bl/bloaty/package.nix
index 6ecf4c54d756..9a866eaed416 100644
--- a/pkgs/by-name/bl/bloaty/package.nix
+++ b/pkgs/by-name/bl/bloaty/package.nix
@@ -5,6 +5,7 @@
   zlib,
   zstd,
   fetchFromGitHub,
+  nix-update-script,
   re2,
   abseil-cpp,
   protobuf,
@@ -81,6 +82,10 @@ stdenv.mkDerivation {
     install -Dm755 {.,$out/bin}/bloaty
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     description = "Size profiler for binaries";
     mainProgram = "bloaty";
