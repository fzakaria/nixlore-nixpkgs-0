From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goarista: add passthru.updateScript
Date: Fri, 06 Mar 2026 02:49:27 +0000
Message-ID: <497062.patch.855006103ad2@nixpkgs.nixlore.dev>
In-Reply-To: <497062@nixpkgs.nixlore.dev>
References: <497062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497062/commits/855006103ad2747e1ae7ea4f20c9bac61ec3effc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0e48f6098cc2213ec697609d77fdd3aa53778680)
---
 pkgs/by-name/go/goarista/package.nix |  2 ++
 pkgs/by-name/go/goarista/update.sh   | 11 +++++++++++
 2 files changed, 13 insertions(+)
 create mode 100755 pkgs/by-name/go/goarista/update.sh

diff --git a/pkgs/by-name/go/goarista/package.nix b/pkgs/by-name/go/goarista/package.nix
index fbb9ba440143..cb5de911aad4 100644
--- a/pkgs/by-name/go/goarista/package.nix
+++ b/pkgs/by-name/go/goarista/package.nix
@@ -18,6 +18,8 @@ buildGoModule {
 
   vendorHash = "sha256-n+P3L3dT2kYuTyI2qX/nrLRgFIUsP3kkwNZmRQ8EFRs=";
 
+  passthru.updateScript = ./update.sh;
+
   checkFlags =
     let
       skippedTests = [
diff --git a/pkgs/by-name/go/goarista/update.sh b/pkgs/by-name/go/goarista/update.sh
new file mode 100755
index 000000000000..900cb5dc9643
--- /dev/null
+++ b/pkgs/by-name/go/goarista/update.sh
@@ -0,0 +1,11 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update gnused
+
+set -eou pipefail
+
+nix-update pkgs.goarista --version branch
+
+# The last github release in 2020 was named ockafka-v0.0.5.
+# I don't want this in the version name, it's from when Arista
+# was doing per-package releases in the repo, and not just trunk
+sed -i 's/ockafka-v0\.0\.5-/0-/' pkgs/by-name/go/goarista/package.nix
