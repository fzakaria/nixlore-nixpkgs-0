From: "Robert Cambridge" <robert@cambridge.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cypress: codesign darwin binaries
Date: Thu, 11 Jun 2026 19:36:54 +0000
Message-ID: <530837.patch.bf40b8c49880@nixpkgs.nixlore.dev>
In-Reply-To: <530837@nixpkgs.nixlore.dev>
References: <530837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530837/commits/bf40b8c498802ac4e74e2e90bf1871f3c65f86e3
X-GitHub-Login: rcambrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cypress fails to open on macOS when its bundled binaries are not signed.
Add the Darwin auto-signing hook so Mach-O binaries in the prebuilt app
bundle are ad-hoc signed during fixup.

Assisted-by: GPT-5.5
---
 pkgs/by-name/cy/cypress/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cy/cypress/package.nix b/pkgs/by-name/cy/cypress/package.nix
index 0bc132727e15..11170463fc34 100644
--- a/pkgs/by-name/cy/cypress/package.nix
+++ b/pkgs/by-name/cy/cypress/package.nix
@@ -1,6 +1,7 @@
 {
   alsa-lib,
   autoPatchelfHook,
+  darwin,
   fetchzip,
   gtk2,
   gtk3,
@@ -55,6 +56,9 @@ stdenv.mkDerivation rec {
     unzip
     makeShellWrapper
   ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.autoSignDarwinBinariesHook
+  ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     autoPatchelfHook
     # override doesn't preserve splicing https://github.com/NixOS/nixpkgs/issues/132651
