From: "Youser Nayme" <7685106-NeuralModder@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airshipper: 0.17 -> 0.18
Date: Sat, 07 Nov 2026 14:22:14 +0000
Message-ID: <584508.patch.b3d51b572d5c@nixpkgs.nixlore.dev>
In-Reply-To: <584508@nixpkgs.nixlore.dev>
References: <584508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584508/commits/b3d51b572d5c4db1d7eeb2e969c3dfafb5663c7f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small update that, among some other things, fixes airshipper's part of
\#576544.
Also, we've switched our crypto library from openssl to ring
(https://docs.rs/ring), which, being a plain old rust crate, doesn't
have the option to be dynamically linked (and thus being updated
downstream). Sorry about that.

(cherry picked from commit 947805e90f092110286679638824c67ec535d7b1)
---
 pkgs/by-name/ai/airshipper/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ai/airshipper/package.nix b/pkgs/by-name/ai/airshipper/package.nix
index e8d7864d54c8..e6705eed5b44 100644
--- a/pkgs/by-name/ai/airshipper/package.nix
+++ b/pkgs/by-name/ai/airshipper/package.nix
@@ -2,7 +2,6 @@
   lib,
   rustPlatform,
   fetchFromGitLab,
-  openssl,
   libGL,
   vulkan-loader,
   wayland,
@@ -46,19 +45,18 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "airshipper";
-  version = "0.17.0";
+  version = "0.18.0";
 
   src = fetchFromGitLab {
     owner = "Veloren";
     repo = "airshipper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M89RswC08MZnNfk2T1+rtDajTpDGTnJoZ2U8bU5U2+0=";
+    hash = "sha256-8OZNYkBZFNFk81C9XkHI4ShaZ3wgqdeglTGzfoekgNo=";
   };
 
-  cargoHash = "sha256-ry0hFvMDnotDQu6mqgyt+6hKOvGRJLmZKs3SxEVtDRg=";
+  cargoHash = "sha256-9xqGeiia5gGKhuDoWNTnYeBSnDmi75PBWN82ABRc5/4=";
 
   buildInputs = [
-    openssl
     wayland
     wayland-protocols
     libxkbcommon
