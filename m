From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] incus: loosen go requirement to 1.26.6
Date: Fri, 28 Aug 2026 01:01:37 +0000
Message-ID: <557212.patch.46dd8d8b99fa@nixpkgs.nixlore.dev>
In-Reply-To: <557212@nixpkgs.nixlore.dev>
References: <557212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557212/commits/46dd8d8b99fa6f083c4c9996a904d6da7a0f2436
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/incus/go_1_26_6.patch | 12 ++++++++++++
 pkgs/by-name/in/incus/package.nix     |  4 +++-
 2 files changed, 15 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/in/incus/go_1_26_6.patch

diff --git a/pkgs/by-name/in/incus/go_1_26_6.patch b/pkgs/by-name/in/incus/go_1_26_6.patch
new file mode 100644
index 000000000000..2544f77a1c3c
--- /dev/null
+++ b/pkgs/by-name/in/incus/go_1_26_6.patch
@@ -0,0 +1,12 @@
+diff --git i/go.mod w/go.mod
+index 0fd8ca7b49..9b7b05b433 100644
+--- i/go.mod
++++ w/go.mod
+@@ -1,6 +1,6 @@
+ module github.com/lxc/incus/v7
+ 
+-go 1.26.7
++go 1.26.6
+ 
+ require (
+ 	github.com/FuturFusion/vsock v0.0.0-20260219213046-d78a7104f821
diff --git a/pkgs/by-name/in/incus/package.nix b/pkgs/by-name/in/incus/package.nix
index ba73221152a9..ed520180bcae 100644
--- a/pkgs/by-name/in/incus/package.nix
+++ b/pkgs/by-name/in/incus/package.nix
@@ -2,7 +2,9 @@ import ./generic.nix {
   hash = "sha256-9q4YrumeCb8u0O6e0Ftisb33s2dz/DOdUO3JD05W8K0=";
   version = "7.4.0";
   vendorHash = "sha256-zplmn+JH/zEaQgo2xa5wzc6rCIb5tLIVlM1vYJpw9zQ=";
-  patches = fetchpatch2: [ ];
+  patches = fetchpatch2: [
+    ./go_1_26_6.patch
+  ];
   nixUpdateExtraArgs = [
     "--override-filename=pkgs/by-name/in/incus/package.nix"
   ];
