From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] WIP: cygwin.rebase: init at 4.6.6
Date: Tue, 30 Sep 2025 16:24:47 +0000
Message-ID: <447520.patch.523ea40e5ac5@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/523ea40e5ac5d4b0d569516248f2b17650eacc27
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/cygwin/default.nix        |  2 ++
 pkgs/os-specific/cygwin/rebase/default.nix | 22 ++++++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/os-specific/cygwin/rebase/default.nix

diff --git a/pkgs/os-specific/cygwin/default.nix b/pkgs/os-specific/cygwin/default.nix
index 2a8bb75ad17d..798aadf47aa6 100644
--- a/pkgs/os-specific/cygwin/default.nix
+++ b/pkgs/os-specific/cygwin/default.nix
@@ -20,6 +20,8 @@ makeScopeWithSplicing' {
       newlib-cygwin = callPackage ./newlib-cygwin { };
       newlib-cygwin-headers = callPackage ./newlib-cygwin { headersOnly = true; };
 
+      rebase = callPackage ./rebase { };
+
       tests = callPackage ./tests { };
     };
 }
diff --git a/pkgs/os-specific/cygwin/rebase/default.nix b/pkgs/os-specific/cygwin/rebase/default.nix
new file mode 100644
index 000000000000..fd26fc8e3b89
--- /dev/null
+++ b/pkgs/os-specific/cygwin/rebase/default.nix
@@ -0,0 +1,22 @@
+{
+  autoreconfHook,
+  fetchgit,
+  lib,
+  stdenv,
+  w32api-headers,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rebase";
+  version = "4.6.6";
+
+  src = fetchgit {
+    url = "https://cygwin.com/git/cygwin-apps/rebase.git";
+    rev = "${pname}-${version}";
+    hash = "sha256-mZNPjgIwkUPOBZvMMVeVTXqJRu/sXVoZshm9Q1oa2u0=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ autoreconfHook ];
+}
