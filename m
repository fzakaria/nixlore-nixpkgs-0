From: "Sergei G." <mailgrishy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-avahi-cname: 2.7.0 -> 3.0.0
Date: Sun, 06 Dec 2026 09:53:57 +0000
Message-ID: <598264.patch.89e149e394aa@nixpkgs.nixlore.dev>
In-Reply-To: <598264@nixpkgs.nixlore.dev>
References: <598264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598264/commits/89e149e394aa45bf9150970a92a165936e0d5afe
X-GitHub-Login: grishy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/grishy/go-avahi-cname/releases/tag/v3.0.0
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/go/go-avahi-cname/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/go/go-avahi-cname/package.nix b/pkgs/by-name/go/go-avahi-cname/package.nix
index 1235102256ec..49b0a6cdb623 100644
--- a/pkgs/by-name/go/go-avahi-cname/package.nix
+++ b/pkgs/by-name/go/go-avahi-cname/package.nix
@@ -7,29 +7,24 @@
 
 buildGo127Module (finalAttrs: {
   pname = "go-avahi-cname";
-  version = "2.7.0";
+  version = "3.0.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "grishy";
     repo = "go-avahi-cname";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-X3v+7ymiYENfsFJirVWtA8IETlT56ztPgEm7W2cPzLs=";
+    hash = "sha256-JsIpLwZtSUp+N5CROiQo0VOTBnTuzlYmCPmhG1ikzHs=";
   };
 
-  vendorHash = "sha256-4ZHzgYjwg8ye94hoEMmQibEzbGQb/lilq2PbYPCHyhY=";
+  vendorHash = "sha256-25mTJ8LJcvB/tA3kYM9TGufshBiAi2YnN/eRZRrGnSk=";
 
   ldflags = [
     "-w"
     "-s"
     "-X=main.version=${finalAttrs.version}"
-    "-X=main.commit=${finalAttrs.src.rev}"
-    "-X=main.date=1970-01-01T00:00:00Z"
   ];
 
-  # bind: operation not permitted
-  __darwinAllowLocalNetworking = true;
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -37,7 +32,10 @@ buildGo127Module (finalAttrs: {
     homepage = "https://github.com/grishy/go-avahi-cname";
     changelog = "https://github.com/grishy/go-avahi-cname/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ sarahec ];
+    maintainers = with lib.maintainers; [
+      grishy
+      sarahec
+    ];
     mainProgram = "go-avahi-cname";
   };
 })
