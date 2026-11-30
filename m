From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yallback: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 19:02:16 +0000
Message-ID: <595727.patch.ad9254a9cee3@nixpkgs.nixlore.dev>
In-Reply-To: <595727@nixpkgs.nixlore.dev>
References: <595727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595727/commits/ad9254a9cee3e35990f5c381fa9a15404aad6fa2
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ya/yallback/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yallback/package.nix b/pkgs/by-name/ya/yallback/package.nix
index 2a401f39918b..2a0a3652531a 100644
--- a/pkgs/by-name/ya/yallback/package.nix
+++ b/pkgs/by-name/ya/yallback/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "abathur";
     repo = "yallback";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-t+fdnDJMFiFqN23dSY3TnsZsIDcravtwdNKJ5MiZosE=";
   };
 
@@ -23,6 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   nativeBuildInputs = [ makeWrapper ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   installPhase = ''
     install -Dv yallback $out/bin/yallback
     wrapProgram $out/bin/yallback --prefix PATH : ${lib.makeBinPath [ coreutils ]}
