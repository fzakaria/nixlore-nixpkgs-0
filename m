From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] func: 1.16.2 -> 1.20.1
Date: Thu, 15 Jan 2026 15:35:11 +0000
Message-ID: <480399.patch.52d17da0aa86@nixpkgs.nixlore.dev>
In-Reply-To: <480399@nixpkgs.nixlore.dev>
References: <480399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480399/commits/52d17da0aa861d12981ed7cab4d3a30bb00c1029
X-GitHub-Login: FrostCoreAlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 156b33dcbb522e663485eda769406b858356b762)
---
 pkgs/by-name/fu/func/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fu/func/package.nix b/pkgs/by-name/fu/func/package.nix
index a2a5b15cd8ef..8bbbd2f9dd96 100644
--- a/pkgs/by-name/fu/func/package.nix
+++ b/pkgs/by-name/fu/func/package.nix
@@ -10,24 +10,24 @@
 
 buildGoModule (finalAttrs: {
   pname = "func";
-  version = "1.16.2";
+  version = "1.20.1";
 
   src = fetchFromGitHub {
     owner = "knative";
     repo = "func";
     tag = "knative-v${finalAttrs.version}";
-    hash = "sha256-nbS7X5WPu+WBtPUKShE5aWve5m2gw2naQQzNeG7pbGM=";
+    hash = "sha256-SYqkWE7dVFy6stibcWayU2J+oIFIfwNDoK6TzchgBzo=";
   };
 
-  vendorHash = "sha256-Gn+nyck/VOwf8iKPeyLvsPWOpfdN/maUcQOLFAU0oic=";
+  vendorHash = "sha256-F/TQ1QwfQfum1DOY2xrzpTlm7jvuJQUjtBLY6pZfTh8=";
 
   subPackages = [ "cmd/func" ];
 
   ldflags = [
-    "-X knative.dev/func/pkg/app.vers=v${finalAttrs.version}"
+    "-X knative.dev/func/pkg/version.Vers=v${finalAttrs.version}"
     "-X main.date=19700101T000000Z"
-    "-X knative.dev/func/pkg/app.hash=${finalAttrs.version}"
-    "-X knative.dev/func/pkg/app.kver=${finalAttrs.src.tag}"
+    "-X knative.dev/func/pkg/version.Hash=${finalAttrs.version}"
+    "-X knative.dev/func/pkg/version.Kver=${finalAttrs.src.tag}"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
