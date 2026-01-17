From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krew: adopt modern best practices
Date: Sat, 17 Jan 2026 08:39:59 +0000
Message-ID: <480951.patch.a6e25bb7b834@nixpkgs.nixlore.dev>
In-Reply-To: <480951@nixpkgs.nixlore.dev>
References: <480951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480951/commits/a6e25bb7b834d609cfb943fec52b3e298b443620
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use finalAttrs pattern instead of rec
- Replace rev with tag for GitHub releases
- Replace sha256 with hash
- Add ldflags for binary stripping
- Add nix-update-script for easier updates
- Add changelog URL to meta
---
 pkgs/by-name/kr/krew/package.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/kr/krew/package.nix b/pkgs/by-name/kr/krew/package.nix
index f6db56c236e6..5dc49d77d4de 100644
--- a/pkgs/by-name/kr/krew/package.nix
+++ b/pkgs/by-name/kr/krew/package.nix
@@ -4,17 +4,18 @@
   fetchFromGitHub,
   makeWrapper,
   gitMinimal,
+  nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "krew";
   version = "0.4.5";
 
   src = fetchFromGitHub {
     owner = "kubernetes-sigs";
     repo = "krew";
-    rev = "v${version}";
-    sha256 = "sha256-3GoC2HEp9XJe853/JYvX9kAAcFf7XxglVEeU9oQ/5Ms=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3GoC2HEp9XJe853/JYvX9kAAcFf7XxglVEeU9oQ/5Ms=";
   };
 
   vendorHash = "sha256-r4Dywm0+YxWWD59oaKodkldE2uq8hlt9MwOMYDaj6Gc=";
@@ -23,16 +24,27 @@ buildGoModule rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
   postFixup = ''
     wrapProgram $out/bin/krew \
       --prefix PATH : ${lib.makeBinPath [ gitMinimal ]}
   '';
 
+  # krew doesn't support --version and requires kubectl
+  doInstallCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Package manager for kubectl plugins";
     mainProgram = "krew";
     homepage = "https://github.com/kubernetes-sigs/krew";
+    changelog = "https://github.com/kubernetes-sigs/krew/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ vdemeester ];
     license = lib.licenses.asl20;
   };
-}
+})
