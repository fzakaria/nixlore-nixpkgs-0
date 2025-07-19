From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] freestnd-*-hdrs: init at 0-unstable-2025-04-08
Date: Sat, 19 Jul 2025 22:01:48 +0000
Message-ID: <426772.patch.c6e5afd8f28d@nixpkgs.nixlore.dev>
In-Reply-To: <426772@nixpkgs.nixlore.dev>
References: <426772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426772/commits/c6e5afd8f28d9ecec82aa5ee626a6d750b9ecb50
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freestnd-c-hdrs/package.nix   | 32 +++++++++++++++++++
 pkgs/by-name/fr/freestnd-cxx-hdrs/package.nix | 32 +++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/fr/freestnd-c-hdrs/package.nix
 create mode 100644 pkgs/by-name/fr/freestnd-cxx-hdrs/package.nix

diff --git a/pkgs/by-name/fr/freestnd-c-hdrs/package.nix b/pkgs/by-name/fr/freestnd-c-hdrs/package.nix
new file mode 100644
index 000000000000..960cd62eee4e
--- /dev/null
+++ b/pkgs/by-name/fr/freestnd-c-hdrs/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitea,
+  stdenvNoCC,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "freestnd-c-hdrs";
+  version = "0-unstable-2025-04-08";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "osdev";
+    repo = "freestnd-c-hdrs";
+    rev = "4039f438fb1dc1064d8e98f70e1cf122f91b763b";
+    sha256 = "sha256-JMb1DS9+IDqGXdivMdy326kh+5iBniGc2RHihCfhLeA=";
+  };
+
+  makeFlags = [
+    "DESTDIR=/"
+    "PREFIX=$(out)"
+  ];
+
+  meta = {
+    description = "Headers from GCC that can be used in a freestanding environment";
+    homepage = "https://codeberg.org/osdev/freestnd-c-hdrs";
+    platforms = lib.platforms.all;
+    license = with lib.licenses; [
+      gpl3Plus # with GCC Runtime Library Exception
+    ];
+    maintainers = with lib.maintainers; [ lzcunt ];
+  };
+}
diff --git a/pkgs/by-name/fr/freestnd-cxx-hdrs/package.nix b/pkgs/by-name/fr/freestnd-cxx-hdrs/package.nix
new file mode 100644
index 000000000000..17111fbf0822
--- /dev/null
+++ b/pkgs/by-name/fr/freestnd-cxx-hdrs/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitea,
+  stdenvNoCC,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "freestnd-cxx-hdrs";
+  version = "0-unstable-2025-04-08";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "osdev";
+    repo = "freestnd-cxx-hdrs";
+    rev = "85096df5361a4d7ef2ce46947e555ec248c2858e";
+    sha256 = "sha256-sQaIRgJgTLEci7kEJSsiGen/0jWSsyICqB5Ynk6XNu4=";
+  };
+
+  makeFlags = [
+    "DESTDIR=/"
+    "PREFIX=$(out)"
+  ];
+
+  meta = {
+    description = "Headers from GCC's libstdc++ that can be used in a freestanding environment";
+    homepage = "https://codeberg.org/osdev/freestnd-cxx-hdrs";
+    platforms = lib.platforms.all;
+    license = with lib.licenses; [
+      gpl3Plus # with GCC Runtime Library Exception
+    ];
+    maintainers = with lib.maintainers; [ lzcunt ];
+  };
+}
