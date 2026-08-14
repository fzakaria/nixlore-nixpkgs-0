From: "AlexBSoD" <alex@bsoda.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ergohaven-entropy: mark as an IBus engine
Date: Fri, 14 Aug 2026 13:01:31 +0000
Message-ID: <552644.patch.54f8c1f50666@nixpkgs.nixlore.dev>
In-Reply-To: <552644@nixpkgs.nixlore.dev>
References: <552644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552644/commits/54f8c1f506667be29b1c3b1b07e66f427c63bca4
X-GitHub-Login: AlexBSoD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package installs an IBus component and the programs.entropy module
puts it into i18n.inputMethod.ibus.engines, but without this flag the
option rejects it: enabling the module fails with "A definition for
option i18n.inputMethod.ibus.engines.[definition 1-entry 1] is not of
type ibus-engine".
---
 pkgs/by-name/er/ergohaven-entropy/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/er/ergohaven-entropy/package.nix b/pkgs/by-name/er/ergohaven-entropy/package.nix
index bad66fd33a00..c2daca907a89 100644
--- a/pkgs/by-name/er/ergohaven-entropy/package.nix
+++ b/pkgs/by-name/er/ergohaven-entropy/package.nix
@@ -123,6 +123,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   meta = {
+    isIbusEngine = true;
     description = "Modern app for programmable keyboards and input devices";
     longDescription = ''
       Entropy is a desktop app with a modern, minimalist, and intuitive
