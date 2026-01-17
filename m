From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kube-prompt: adopt modern best practices
Date: Sat, 17 Jan 2026 08:39:56 +0000
Message-ID: <480950.patch.83f02e5154e8@nixpkgs.nixlore.dev>
In-Reply-To: <480950@nixpkgs.nixlore.dev>
References: <480950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480950/commits/83f02e5154e87f0d8ad4bd297bf16e550c30aecf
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
 pkgs/by-name/ku/kube-prompt/package.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ku/kube-prompt/package.nix b/pkgs/by-name/ku/kube-prompt/package.nix
index 9d8314851556..85b51448820f 100644
--- a/pkgs/by-name/ku/kube-prompt/package.nix
+++ b/pkgs/by-name/ku/kube-prompt/package.nix
@@ -2,26 +2,38 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "kube-prompt";
   version = "1.0.11";
 
   src = fetchFromGitHub {
     owner = "c-bata";
     repo = "kube-prompt";
-    rev = "v${version}";
-    sha256 = "sha256-9OWsITbC7YO51QzsRwDWvojU54DiuGJhkSGwmesEj9w=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9OWsITbC7YO51QzsRwDWvojU54DiuGJhkSGwmesEj9w=";
   };
 
   vendorHash = "sha256-wou5inOX8vadEBCIBccwSRjtzf0GH1abwNdUu4JBvyM=";
 
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  # kube-prompt doesn't support --version and requires kubernetes config
+  doInstallCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Interactive kubernetes client featuring auto-complete";
     mainProgram = "kube-prompt";
     license = lib.licenses.mit;
     homepage = "https://github.com/c-bata/kube-prompt";
+    changelog = "https://github.com/c-bata/kube-prompt/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ vdemeester ];
   };
-}
+})
