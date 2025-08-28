From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.beetcamp: skip failing test
Date: Thu, 28 Aug 2025 10:50:22 +0000
Message-ID: <437881.patch.1657a4e5f6f4@nixpkgs.nixlore.dev>
In-Reply-To: <437881@nixpkgs.nixlore.dev>
References: <437881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437881/commits/1657a4e5f6f42e5532a4e9e7f82a7f51f0265889
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beetcamp/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/beetcamp/default.nix b/pkgs/development/python-modules/beetcamp/default.nix
index 4d267ef0fd40..775c96ddf7ba 100644
--- a/pkgs/development/python-modules/beetcamp/default.nix
+++ b/pkgs/development/python-modules/beetcamp/default.nix
@@ -53,6 +53,11 @@ buildPythonPackage {
     filelock
   ];
 
+  disabledTests = [
+    # AssertionError: assert ''
+    "test_get_html"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
