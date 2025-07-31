From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] comma: Fix build on old rust version
Date: Thu, 31 Jul 2025 12:06:05 +0000
Message-ID: <429827.patch.08567941276b@nixpkgs.nixlore.dev>
In-Reply-To: <429827@nixpkgs.nixlore.dev>
References: <429827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429827/commits/08567941276b9e0e9abe1817d049e09e78afe43b
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patches attr is down for further backports
---
 pkgs/by-name/co/comma/package.nix      |  4 ++++
 pkgs/by-name/co/comma/rustverfix.patch | 14 ++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/co/comma/rustverfix.patch

diff --git a/pkgs/by-name/co/comma/package.nix b/pkgs/by-name/co/comma/package.nix
index dd35a1b289ca..bd2331ef6d84 100644
--- a/pkgs/by-name/co/comma/package.nix
+++ b/pkgs/by-name/co/comma/package.nix
@@ -31,6 +31,10 @@ rustPlatform.buildRustPackage rec {
       --replace-fail '"fzy"' '"${lib.getExe fzy}"'
   '';
 
+  patches = [
+    ./rustverfix.patch
+  ];
+
   postInstall = ''
     ln -s $out/bin/comma $out/bin/,
 
diff --git a/pkgs/by-name/co/comma/rustverfix.patch b/pkgs/by-name/co/comma/rustverfix.patch
new file mode 100644
index 000000000000..22298c0689cc
--- /dev/null
+++ b/pkgs/by-name/co/comma/rustverfix.patch
@@ -0,0 +1,14 @@
+diff --git a/src/main.rs b/src/main.rs
+index cdd04a0..413139a 100644
+--- a/src/main.rs
++++ b/src/main.rs
+@@ -214,7 +214,7 @@ fn run_command_from_cache(
+ 
+ fn confirmer(run_cmd: &Command) -> bool {
+     loop {
+-        print!("Run '{}'? [Y/n]: ", run_cmd.get_program().display());
++        print!("Run '{}'? [Y/n]: ", run_cmd.get_program().to_string_lossy());
+         io::stdout().flush().unwrap();
+ 
+         let mut input = String::new();
+
