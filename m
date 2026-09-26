From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/51] nixos/paperclip: register split-node module test
Date: Sat, 26 Sep 2026 21:00:30 +0000
Message-ID: <567242.patch.bf0b369ce3a8@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/bf0b369ce3a805f94fcb250ae7f32ec390f1b2ee
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the module-style runTestOn entry point for the native multi-node test instead of the legacy callback harness.

Assisted-by: OpenCode (OpenAI gpt-6-sol)
---
 nixos/tests/all-tests.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5037173bad24..ca14725db768 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1450,7 +1450,7 @@ in
   pangolin = runTest ./pangolin.nix;
   pantalaimon = runTest ./matrix/pantalaimon.nix;
   pantheon = runTest ./pantheon.nix;
-  paperclip = handleTestOn [ "x86_64-linux" ] ./paperclip.nix { };
+  paperclip = runTestOn [ "x86_64-linux" ] ./paperclip.nix;
   paperless = runTest ./paperless.nix;
   papra = runTest ./papra.nix;
   paretosecurity = runTest ./paretosecurity.nix;
