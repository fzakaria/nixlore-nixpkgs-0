From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubesec: cleanup
Date: Fri, 09 Oct 2026 08:25:41 +0000
Message-ID: <572048.patch.998673473f76@nixpkgs.nixlore.dev>
In-Reply-To: <572048@nixpkgs.nixlore.dev>
References: <572048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572048/commits/998673473f76b963de829a34c92919cd223d65d4
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply `__structuredAttrs` and remove `-w` now it's implied by `-s`
---
 pkgs/by-name/ku/kubesec/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ku/kubesec/package.nix b/pkgs/by-name/ku/kubesec/package.nix
index f0cf6ea75c5e..14f9e5dbe1ba 100644
--- a/pkgs/by-name/ku/kubesec/package.nix
+++ b/pkgs/by-name/ku/kubesec/package.nix
@@ -10,6 +10,8 @@ buildGo127Module (finalAttrs: {
   pname = "kubesec";
   version = "2.15.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "controlplaneio";
     repo = "kubesec";
@@ -23,7 +25,6 @@ buildGo127Module (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
     "-X=github.com/controlplaneio/kubesec/v${lib.versions.major finalAttrs.version}/cmd.version=v${finalAttrs.version}"
   ];
 
