From: "NaturalSpottingSmite" <239067163+NaturalSpottingSmite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opsec: init at 1.0.0
Date: Thu, 22 Oct 2026 04:38:23 +0000
Message-ID: <577183.patch.69b9efc37ad8@nixpkgs.nixlore.dev>
In-Reply-To: <577183@nixpkgs.nixlore.dev>
References: <577183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577183/commits/69b9efc37ad8b1c1071ef1d9c9499313488ec2c3
X-GitHub-Login: NaturalSpottingSmite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opsec/go-mod-tidy.patch | 27 +++++++++++++++++++++
 pkgs/by-name/op/opsec/package.nix       | 31 +++++++++++++++++++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/op/opsec/go-mod-tidy.patch
 create mode 100644 pkgs/by-name/op/opsec/package.nix

diff --git a/pkgs/by-name/op/opsec/go-mod-tidy.patch b/pkgs/by-name/op/opsec/go-mod-tidy.patch
new file mode 100644
index 000000000000..3e244a7068a6
--- /dev/null
+++ b/pkgs/by-name/op/opsec/go-mod-tidy.patch
@@ -0,0 +1,27 @@
+commit 2ad1243580cd6e2d7df98ea338befebfaec521bd
+Author: NaturalSpottingSmite <239067163+NaturalSpottingSmite@users.noreply.github.com>
+Date:   Thu Oct 22 04:24:58 2026 +0000
+
+    run go mod tidy
+
+diff --git a/go.mod b/go.mod
+index 7b3443f..3a764d1 100644
+--- a/go.mod
++++ b/go.mod
+@@ -1,3 +1,7 @@
+ module github.com/Naiko8642/opsec
+ 
+ go 1.26.5
++
++require golang.org/x/term v0.47.0
++
++require golang.org/x/sys v0.49.0 // indirect
+diff --git a/go.sum b/go.sum
+index e69de29..31af47c 100644
+--- a/go.sum
++++ b/go.sum
+@@ -0,0 +1,4 @@
++golang.org/x/sys v0.49.0 h1:XbzkgYJHdqh/8m2Uu0W/dQv8nktxx4BFHp1M0gROTXA=
++golang.org/x/sys v0.49.0/go.mod h1:hNLxWAXmnKAxqDtdwIYC4bM9oQPEecfsnNMuSxOs3og=
++golang.org/x/term v0.47.0 h1:cpyOwQkr2Nzxe2p6KnrTG7Ei2wtzjsuSjhpXXepZ/BM=
++golang.org/x/term v0.47.0/go.mod h1:efAfAuG6RKABvg1ArGebRkvX6LXul14SM67o2e4mUCY=
diff --git a/pkgs/by-name/op/opsec/package.nix b/pkgs/by-name/op/opsec/package.nix
new file mode 100644
index 000000000000..d6bad8b22849
--- /dev/null
+++ b/pkgs/by-name/op/opsec/package.nix
@@ -0,0 +1,31 @@
+{
+  fetchFromGitHub,
+  buildGoModule,
+  lib,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "opsec";
+  version = "1.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Naiko8642";
+    repo = "opsec";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OWDdOk4VKWfpYgSYkdfghQbE+Z0AEOBjCfl0FsPIkcE=";
+  };
+
+  patches = [
+    ./go-mod-tidy.patch
+  ];
+
+  vendorHash = "sha256-5NFjKo59hfV0Y+2pQ+1URJHrIZu6DsuABrA93Q3v7gY=";
+
+  meta = {
+    description = "opsec";
+    mainProgram = "opsec";
+    maintainers = [ lib.maintainers.naturalspottingsmite ];
+  };
+})
