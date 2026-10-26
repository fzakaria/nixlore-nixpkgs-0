From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] beamPackages.hex: replace bundled CA certs with cacert
Date: Mon, 26 Oct 2026 02:46:19 +0000
Message-ID: <579058.patch.bfee74d62677@nixpkgs.nixlore.dev>
In-Reply-To: <579058@nixpkgs.nixlore.dev>
References: <579058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579058/commits/bfee74d6267700908e4271d2d111668580122b88
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5.5 low in claude-code/2.1.303
(cherry picked from commit 6f736f3082a1db36d667d0d6b0bd8a7641ccf61a)
---
 pkgs/development/beam-modules/hex/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
index ba8a5016a51e..b34b350907ff 100644
--- a/pkgs/development/beam-modules/hex/default.nix
+++ b/pkgs/development/beam-modules/hex/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  cacert,
   fetchFromGitHub,
   writeText,
   elixir,
@@ -27,6 +28,10 @@ let
         sha256 = "sha256-lOoD6mzctGk9xHNJiribDMVWQ9xrr2N5eluJalirESk=";
       };
 
+      postPatch = ''
+        cp ${cacert}/etc/ssl/certs/ca-bundle.crt lib/hex/http/ca-bundle.crt
+      '';
+
       setupHook = writeText "setupHook.sh" ''
         addToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
       '';
