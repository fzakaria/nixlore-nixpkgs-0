From: "Dhananjay Balan" <mail@dbalan.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitinerary-workbench: init at unstable-2026-08-20
Date: Sun, 27 Sep 2026 12:30:54 +0000
Message-ID: <567471.patch.546c2f4f71c5@nixpkgs.nixlore.dev>
In-Reply-To: <567471@nixpkgs.nixlore.dev>
References: <567471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567471/commits/546c2f4f71c58a0768cfeb35835e82d550dcc98b
X-GitHub-Login: dbalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/default.nix                     |  1 +
 .../kde/gear/kitinerary-workbench/default.nix | 20 +++++++++++++++++++
 pkgs/kde/generated/licenses.json              |  5 +++++
 3 files changed, 26 insertions(+)
 create mode 100644 pkgs/kde/gear/kitinerary-workbench/default.nix

diff --git a/pkgs/kde/gear/default.nix b/pkgs/kde/gear/default.nix
index e41fcc5285d8..0ed8b4ae1aa9 100644
--- a/pkgs/kde/gear/default.nix
+++ b/pkgs/kde/gear/default.nix
@@ -125,6 +125,7 @@
   kiriki = callPackage ./kiriki { };
   kiten = callPackage ./kiten { };
   kitinerary = callPackage ./kitinerary { };
+  kitinerary-workbench = callPackage ./kitinerary-workbench { };
   kjournald = callPackage ./kjournald { };
   kjumpingcube = callPackage ./kjumpingcube { };
   kldap = callPackage ./kldap { };
diff --git a/pkgs/kde/gear/kitinerary-workbench/default.nix b/pkgs/kde/gear/kitinerary-workbench/default.nix
new file mode 100644
index 000000000000..38a9cfbfaf17
--- /dev/null
+++ b/pkgs/kde/gear/kitinerary-workbench/default.nix
@@ -0,0 +1,20 @@
+{
+  fetchFromGitLab,
+  lib,
+  mkKdeDerivation,
+}:
+
+mkKdeDerivation {
+  pname = "kitinerary-workbench";
+  version = "0-unstable-2026-08-20";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "pim";
+    repo = "kitinerary-workbench";
+    rev = "d6b87d36c8de216cc64c9dd756532657bd4d2818";
+    hash = "sha256-JPf783CbwRigZCU7IEQbQbOSj3ue2592O8GDKohp4ug=";
+  };
+
+  meta.mainProgram = "kitinerary-workbench";
+}
diff --git a/pkgs/kde/generated/licenses.json b/pkgs/kde/generated/licenses.json
index cf2383a40669..4f61245898b3 100644
--- a/pkgs/kde/generated/licenses.json
+++ b/pkgs/kde/generated/licenses.json
@@ -1478,6 +1478,11 @@
     "LGPL-2.0-or-later",
     "ODbL-1.0"
   ],
+  "kitinerary-workbench": [
+    "BSD-3-Clause",
+    "CC0-1.0",
+    "LGPL-2.0-or-later"
+  ],
   "kjobwidgets": [
     "BSD-2-Clause",
     "CC0-1.0",
