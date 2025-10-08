From: "Ra77a3l3-jar" <raffaelemeo77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] leetcode-tui: init at 0.5.2
Date: Wed, 08 Oct 2025 16:34:30 +0000
Message-ID: <449988.patch.16f9f48b774a@nixpkgs.nixlore.dev>
In-Reply-To: <449988@nixpkgs.nixlore.dev>
References: <449988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449988/commits/16f9f48b774ae5237fee20c4b174e77b33ed608e
X-GitHub-Login: Ra77a3l3-jar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Terminal UI for LeetCode - browse stats and manage problems from the terminal.
This package provides a lightweight, interactive terminal user interface for
LeetCode that allows competitive programming practice without using the web
interface.
---
 maintainers/maintainer-list.nix          |  6 +++
 pkgs/by-name/le/leetcode-tui/flake.lock  | 22 ++++++++
 pkgs/by-name/le/leetcode-tui/flake.nix   | 33 ++++++++++++
 pkgs/by-name/le/leetcode-tui/package.nix | 65 ++++++++++++++++++++++++
 4 files changed, 126 insertions(+)
 create mode 100644 pkgs/by-name/le/leetcode-tui/flake.lock
 create mode 100644 pkgs/by-name/le/leetcode-tui/flake.nix
 create mode 100644 pkgs/by-name/le/leetcode-tui/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f55f28805d45..52f879055f84 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21302,6 +21302,12 @@
     githubId = 30029970;
     keys = [ { fingerprint = "FA05 8A29 B45E 06C0 8FE9  4907 05D2 BE42 F3EC D7CC"; } ];
   };
+  Ra77a3l3-jar = {
+    name = "Raffaele Meo";
+    email = "raffaelemeo77@gmail.com";
+    github = "Ra77a3l3-jar";
+    githubId = 175424218;
+  };
   raboof = {
     email = "arnout@bzzt.net";
     matrix = "@raboof:matrix.org";
diff --git a/pkgs/by-name/le/leetcode-tui/flake.lock b/pkgs/by-name/le/leetcode-tui/flake.lock
new file mode 100644
index 000000000000..c48f561ba545
--- /dev/null
+++ b/pkgs/by-name/le/leetcode-tui/flake.lock
@@ -0,0 +1,22 @@
+{
+  "nodes": {
+    "nixpkgs": {
+      "locked": {
+        "path": "../../../..",
+        "type": "path"
+      },
+      "original": {
+        "path": "../../../..",
+        "type": "path"
+      },
+      "parent": []
+    },
+    "root": {
+      "inputs": {
+        "nixpkgs": "nixpkgs"
+      }
+    }
+  },
+  "root": "root",
+  "version": 7
+}
diff --git a/pkgs/by-name/le/leetcode-tui/flake.nix b/pkgs/by-name/le/leetcode-tui/flake.nix
new file mode 100644
index 000000000000..d9ebf0bdf878
--- /dev/null
+++ b/pkgs/by-name/le/leetcode-tui/flake.nix
@@ -0,0 +1,33 @@
+{
+  description = "Terminal UI for LeetCode";
+
+  inputs = {
+    nixpkgs.url = "path:../../../..";
+  };
+
+  outputs =
+    { self, nixpkgs }:
+    let
+      system = "x86_64-linux";
+      pkgs = nixpkgs.legacyPackages.${system};
+      leetcode-tui = pkgs.callPackage ./package.nix { };
+    in
+    {
+      packages.${system} = {
+        default = leetcode-tui;
+        leetcode-tui = leetcode-tui;
+      };
+
+      apps.${system} = {
+        default = {
+          type = "app";
+          program = "${leetcode-tui}/bin/leetui";
+        };
+
+        leetcode-tui = {
+          type = "app";
+          program = "${leetcode-tui}/bin/leetui";
+        };
+      };
+    };
+}
diff --git a/pkgs/by-name/le/leetcode-tui/package.nix b/pkgs/by-name/le/leetcode-tui/package.nix
new file mode 100644
index 000000000000..b871c180f90a
--- /dev/null
+++ b/pkgs/by-name/le/leetcode-tui/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  stdenv,
+  darwin,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "leetcode-tui";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "akarsh1995";
+    repo = "leetcode-tui";
+    rev = "53a4b89c135bace07f4002e7646c5fdd06181a61";
+    sha256 = "1iz5dv2aq7ldl7cq6qdgx2rxrbhkxyng6b6v0fndhly59bhg6p4a";
+  };
+
+  cargoHash = "sha256-JJMsJxadEHgo7Xk57zsjchEYZPUL31eJ3BmDA/f4rxI=";
+
+  # Ensure openssl-sys uses Nix's OpenSSL and build the right workspace member
+  OPENSSL_NO_VENDOR = 1;
+  cargoBuildFlags = [
+    "-p"
+    "leetcode-tui-rs"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ]
+  ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+    darwin.apple_sdk.frameworks.SystemConfiguration
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Terminal UI for LeetCode - browse stats and manage problems from the terminal";
+    longDescription = ''
+      A lightweight, interactive terminal user interface for LeetCode that allows you to:
+      - Browse questions grouped by categories
+      - Read and solve problems in multiple programming languages
+      - Submit and run solutions directly from the terminal
+      - View your performance statistics
+      - Search problems by ID, topic, or title
+      - Work with popular problem sets like Neetcode 75
+
+      The tool provides a resource-efficient alternative to the web interface while
+      maintaining full functionality for competitive programming practice.
+    '';
+    homepage = "https://github.com/akarsh1995/leetcode-tui";
+    license = licenses.mit;
+    mainProgram = "leetui";
+    platforms = platforms.all;
+    maintainers = with maintainers; [ Ra77a3l3-jar ];
+  };
+}
