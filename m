From: "stephen" <steveoncaffeine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] z13ctl: 1.3.2 -> 1.4.2
Date: Mon, 09 Nov 2026 13:17:18 +0000
Message-ID: <585449.patch.edf67071343d@nixpkgs.nixlore.dev>
In-Reply-To: <585449@nixpkgs.nixlore.dev>
References: <585449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585449/commits/edf67071343d0a53e2aad1da4999b222e5de1ab3
X-GitHub-Login: badheuristic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/z1/z13ctl/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/z1/z13ctl/package.nix b/pkgs/by-name/z1/z13ctl/package.nix
index b95f3529bd39..20dc6ce6473e 100644
--- a/pkgs/by-name/z1/z13ctl/package.nix
+++ b/pkgs/by-name/z1/z13ctl/package.nix
@@ -8,16 +8,24 @@
 
 buildGoModule (finalAttrs: {
   pname = "z13ctl";
-  version = "1.3.2";
+  version = "1.4.2";
 
   src = fetchFromGitHub {
     owner = "dahui";
     repo = "z13ctl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oHGZS45ciompNiSWqP1yS4WnKV47QrO7lBQS4cLwgDs=";
+    hash = "sha256-VXZJe7CydX5dIggAF2QAL0SVnoJ4xnD6BeAfi8gTLnU=";
   };
 
-  vendorHash = "sha256-KtH7NnJczELuDXCQK7VnI1Cg7if9USxyuADEuYhETwk=";
+  # Upstream bumped github.com/dahui/z13ctl/api to v1.3.0 in go.mod without updating go.sum
+  postPatch = ''
+      cat >> go.sum <<EOF
+    github.com/dahui/z13ctl/api v1.3.0 h1:ZGvu9ezfgr6vzHfx9As/IlaxK7b4xFQ9uP7yABlu0rs=
+    github.com/dahui/z13ctl/api v1.3.0/go.mod h1:WaV3cyrZkszY22RbnJh05/YXMapnP3BcyiAvtyRLnj8=
+    EOF
+  '';
+
+  vendorHash = "sha256-Fik/Tks4fWNA9uhRj7WTYXQlLcluPXrJq1OATTjhMuo=";
 
   subPackages = [ "." ];
 
