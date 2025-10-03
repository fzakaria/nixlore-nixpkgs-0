From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] knowsmore: disable failing test
Date: Fri, 03 Oct 2025 23:03:25 +0000
Message-ID: <448369.patch.3f8fc8725b34@nixpkgs.nixlore.dev>
In-Reply-To: <448369@nixpkgs.nixlore.dev>
References: <448369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448369/commits/3f8fc8725b34c221c29f401c49240a3dc96dfdd8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knowsmore/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/kn/knowsmore/package.nix b/pkgs/by-name/kn/knowsmore/package.nix
index 732b093bdd8b..8b753b9e0f64 100644
--- a/pkgs/by-name/kn/knowsmore/package.nix
+++ b/pkgs/by-name/kn/knowsmore/package.nix
@@ -47,6 +47,11 @@ python3.pkgs.buildPythonApplication rec {
 
   enabledTestPaths = [ "tests/tests*" ];
 
+  disabledTests = [
+    # Issue with later neo4j versions
+    "test_create_db"
+  ];
+
   meta = with lib; {
     description = "Tool for pentesting Microsoft Active Directory";
     homepage = "https://github.com/helviojunior/knowsmore";
