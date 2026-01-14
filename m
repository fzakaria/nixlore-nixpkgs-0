From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dnsdiag: migrate to finalAttrs
Date: Wed, 14 Jan 2026 15:47:49 +0000
Message-ID: <480071.patch.f2de6f8a5b01@nixpkgs.nixlore.dev>
In-Reply-To: <480071@nixpkgs.nixlore.dev>
References: <480071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480071/commits/f2de6f8a5b010a3c7ca754bb8d8b345e64315f08
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsdiag/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dn/dnsdiag/package.nix b/pkgs/by-name/dn/dnsdiag/package.nix
index 1a7a326e13ae..fd01412f36bc 100644
--- a/pkgs/by-name/dn/dnsdiag/package.nix
+++ b/pkgs/by-name/dn/dnsdiag/package.nix
@@ -4,7 +4,7 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "dnsdiag";
   version = "2.9.2";
   pyproject = true;
@@ -12,7 +12,7 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "farrokhi";
     repo = "dnsdiag";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-AWMtdx70FW6L3JVQH5DNbzJGJ7kfw7THQNlTiyZ16c0=";
   };
 
@@ -35,9 +35,9 @@ python3.pkgs.buildPythonApplication rec {
   meta = {
     description = "DNS Measurement, Troubleshooting and Security Auditing Toolset";
     homepage = "https://github.com/farrokhi/dnsdiag";
-    changelog = "https://github.com/farrokhi/dnsdiag/releases/tag/${src.tag}";
+    changelog = "https://github.com/farrokhi/dnsdiag/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "dnsdiag";
   };
-}
+})
