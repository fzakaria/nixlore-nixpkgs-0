From: "Tony Zedginidze" <tony@boringdystopia.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] librecalculator-bin: enable strict dependencies and structured attributes
Date: Sun, 01 Nov 2026 20:48:25 +0000
Message-ID: <581930.patch.6ffb0ae4dfa3@nixpkgs.nixlore.dev>
In-Reply-To: <581930@nixpkgs.nixlore.dev>
References: <581930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581930/commits/6ffb0ae4dfa3664aaace41fbecbba016a69fd4a7
X-GitHub-Login: tonyzedginidze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the two settings required by nixpkgs-vet.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/li/librecalculator-bin/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/librecalculator-bin/package.nix b/pkgs/by-name/li/librecalculator-bin/package.nix
index a9d1cd89a86a..1fbfcbee91b7 100644
--- a/pkgs/by-name/li/librecalculator-bin/package.nix
+++ b/pkgs/by-name/li/librecalculator-bin/package.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "librecalculator-bin";
   version = "0.1.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "https://github.com/tonyzedginidze/librecalculator/releases/download/v${finalAttrs.version}/Libre.Calculator_${finalAttrs.version}_amd64.deb";
     sha256 = "f4cebcae62a68de1a0fc062a7d9e2abbb3b14a096ca731ceed79018e27f73d24";
