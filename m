From: "Joshua Ferguson" <joshua.ferguson.273@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] taws: init at 1.2.1
Date: Sun, 05 Apr 2026 00:43:32 +0000
Message-ID: <506812.patch.de0dd5a41802@nixpkgs.nixlore.dev>
In-Reply-To: <506812@nixpkgs.nixlore.dev>
References: <506812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506812/commits/de0dd5a41802586f415c51e63e40c2ba0ad76f53
X-GitHub-Login: skewballfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taws/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ta/taws/package.nix b/pkgs/by-name/ta/taws/package.nix
index f0ed6e11fba7..48a636aa2178 100644
--- a/pkgs/by-name/ta/taws/package.nix
+++ b/pkgs/by-name/ta/taws/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   openssl,
   makeWrapper,
-  ssm-session-manager-plugin ? null,
+  ssm-session-manager-plugin,
   stdenv,
   testers,
   nix-update-script,
@@ -19,22 +19,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "huseyinbabal";
     repo = "taws";
-    rev = "cce20b064f758feb263fc266a83473f5b96ed741";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-76dC5ZLhQkItqGdWkq+U8mzimjDAAkzzpopx8ZPHCx4=";
   };
 
   cargoHash = "sha256-62Pk1RRx0eErGWNCYEyw0jFoNp97a+1kn5brgd81P5k=";
 
-  nativeBuildInputs = [ pkg-config ] ++ lib.optional (ssm-session-manager-plugin != null) makeWrapper;
+  nativeBuildInputs = [ pkg-config makeWrapper ];
 
   buildInputs = [ openssl ];
 
-  postInstall = lib.optionalString (ssm-session-manager-plugin != null) ''
+  postInstall = ''
     wrapProgram $out/bin/taws \
       --prefix PATH : ${lib.makeBinPath [ ssm-session-manager-plugin ]}
   '';
 
-  # adapting the test from k9s since it's a similar tool
+
   passthru = {
     tests.version = testers.testVersion {
       package = taws;
