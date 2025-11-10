From: "Emi Katagiri-Simpson" <emi@alchemi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] passhole: Add tests for basic functionality
Date: Mon, 10 Nov 2025 01:19:58 +0000
Message-ID: <460216.patch.f7516ee649b3@nixpkgs.nixlore.dev>
In-Reply-To: <460216@nixpkgs.nixlore.dev>
References: <460216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460216/commits/f7516ee649b31447a45639a5260cdd76f3b438e8
X-GitHub-Login: alch-emi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passhole/package.nix |  3 +++
 pkgs/by-name/pa/passhole/test.nix    | 27 +++++++++++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/pa/passhole/test.nix

diff --git a/pkgs/by-name/pa/passhole/package.nix b/pkgs/by-name/pa/passhole/package.nix
index b891ab00bc0f..93c0fe12271b 100644
--- a/pkgs/by-name/pa/passhole/package.nix
+++ b/pkgs/by-name/pa/passhole/package.nix
@@ -4,6 +4,7 @@
   python3Packages,
   nix-update-script,
   fetchpatch2,
+  callPackage,
 }:
 
 let
@@ -54,6 +55,8 @@ buildPythonApplication rec {
   pyproject = true;
   build-system = [ setuptools ];
 
+  passthru.tests.basicFunctionality = callPackage ./test.nix { };
+
   passthru.updateScript = nix-update-script { };
   meta = with lib; {
     homepage = "https://github.com/Evidlo/passhole";
diff --git a/pkgs/by-name/pa/passhole/test.nix b/pkgs/by-name/pa/passhole/test.nix
new file mode 100644
index 000000000000..ca388f04be48
--- /dev/null
+++ b/pkgs/by-name/pa/passhole/test.nix
@@ -0,0 +1,27 @@
+{ runCommand, passhole }:
+
+runCommand "passhole-basic-test"
+  {
+    nativeBuildInputs = [ passhole ];
+
+    expectedList = "mypass\n";
+    expectedPassword = "pword";
+    expectedUsername = "uname";
+  }
+  ''
+    mkdir $out/
+
+    # Setup the database with a single password
+    passhole --config ./config.ini init --database ./db.kdbx --keyfile ./keyfile.txt --name test-database
+    echo -e 'uname\npword\npword\nhttps://example.com\n\n' | passhole --config ./config.ini --no-password add mypass
+
+    # Test the database
+    passhole --config ./config.ini list > $out/list.txt
+    passhole --config ./config.ini show mypass --field password > $out/password.txt
+    passhole --config ./config.ini show mypass --field username > $out/username.txt
+
+    # Check that the output was correct
+    cmp $out/list.txt <(echo -n "$expectedList")
+    cmp $out/password.txt <(echo -n "$expectedPassword")
+    cmp $out/username.txt <(echo -n "$expectedUsername")
+  ''
