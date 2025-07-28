From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cve-prioritizer: 1.9.0 -> 1.10.1
Date: Mon, 28 Jul 2025 09:33:46 +0000
Message-ID: <429043.patch.583a98175b1e@nixpkgs.nixlore.dev>
In-Reply-To: <429043@nixpkgs.nixlore.dev>
References: <429043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429043/commits/583a98175b1e35de1be2b9bd00cecca4d1ceacf4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cv/cve-prioritizer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cv/cve-prioritizer/package.nix b/pkgs/by-name/cv/cve-prioritizer/package.nix
index dde4e6415855..5d69b4995bf3 100644
--- a/pkgs/by-name/cv/cve-prioritizer/package.nix
+++ b/pkgs/by-name/cv/cve-prioritizer/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "cve-prioritizer";
-  version = "1.9.0";
+  version = "1.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TURROKS";
     repo = "CVE_Prioritizer";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-FJN/AM4NFctMszzIBdvww7OtC7fimb++tbtRZ77ll5c=";
+    tag = "v${version}";
+    hash = "sha256-Yy5jVpxb3e2lCpxMaxDdXBGh8by5lmGi+G+kJguA3AA=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
@@ -34,7 +34,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = {
     description = "Vulnerability patching with CVSS, EPSS, and CISA's Known Exploited Vulnerabilities";
     homepage = "https://github.com/TURROKS/CVE_Prioritizer";
-    changelog = "https://github.com/TURROKS/CVE_Prioritizer/releases/tag/v${version}";
+    changelog = "https://github.com/TURROKS/CVE_Prioritizer/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "cve-prioritizer";
