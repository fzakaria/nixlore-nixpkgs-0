From: "commiterate" <111539270+commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gocover-cobertura: 1.3.0 -> 1.4.0
Date: Tue, 07 Oct 2025 17:58:16 +0000
Message-ID: <449586.patch.452c67e7537e@nixpkgs.nixlore.dev>
In-Reply-To: <449586@nixpkgs.nixlore.dev>
References: <449586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449586/commits/452c67e7537e4f33ab990832b68d3be36027db71
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gocover-cobertura/package.nix | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/go/gocover-cobertura/package.nix b/pkgs/by-name/go/gocover-cobertura/package.nix
index 42510a5ee28b..69fec2106052 100644
--- a/pkgs/by-name/go/gocover-cobertura/package.nix
+++ b/pkgs/by-name/go/gocover-cobertura/package.nix
@@ -4,33 +4,33 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "gocover-cobertura";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "boumenot";
     repo = "gocover-cobertura";
-    rev = "v${version}";
-    sha256 = "sha256-Cxv1iuCYHSI0BFR1OLbeDIQfVLlMDxlTgU7ljpXWHjU=";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-9KYNK6YV+iYB5Mmporzzw0aYTPCanvX7JALoP72dMtU=";
   };
 
   deleteVendor = true;
-  vendorHash = "sha256-b1fUikmBnc+q0KsRhK9p4VJjVnt6XFjmX9AE48TAxXg=";
+  vendorHash = "sha256-tPCiU7UVltYaHM1JVRje6EeG6Thn+3qm5I3MjKvD1/o=";
 
   ldflags = [
     "-s"
     "-w"
   ];
 
-  meta = with lib; {
-    homepage = "https://github.com/boumenot/gocover-cobertura";
+  meta = {
     description = "Simple helper tool for generating XML output in Cobertura format for CIs like Jenkins and others from go tool cover output";
+    homepage = "https://github.com/boumenot/gocover-cobertura";
+    license = lib.licenses.mit;
     mainProgram = "gocover-cobertura";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       gabyx
       hmajid2301
     ];
   };
-}
+})
