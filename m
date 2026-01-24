From: "tarzst" <git.3myp3@slmail.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] scx.loader: init at 1.1.1
Date: Sat, 24 Jan 2026 13:17:58 +0000
Message-ID: <483360.patch.4e61bbd7ff8f@nixpkgs.nixlore.dev>
In-Reply-To: <483360@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360/commits/4e61bbd7ff8fb3ef22fd2945329f3e5352e0b02d
X-GitHub-Login: name-tar-xz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/scx/default.nix    |  3 +-
 pkgs/os-specific/linux/scx/scx_loader.nix | 40 +++++++++++++++++++++++
 2 files changed, 42 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/linux/scx/scx_loader.nix

diff --git a/pkgs/os-specific/linux/scx/default.nix b/pkgs/os-specific/linux/scx/default.nix
index 2383882a226e..5079f90a6d08 100644
--- a/pkgs/os-specific/linux/scx/default.nix
+++ b/pkgs/os-specific/linux/scx/default.nix
@@ -5,6 +5,7 @@
 
 lib.mapAttrs (name: scheduler: callPackage scheduler { }) {
   cscheds = import ./scx_cscheds.nix;
-  rustscheds = import ./scx_rustscheds.nix;
   full = import ./scx_full.nix;
+  loader = import ./scx_loader.nix;
+  rustscheds = import ./scx_rustscheds.nix;
 }
diff --git a/pkgs/os-specific/linux/scx/scx_loader.nix b/pkgs/os-specific/linux/scx/scx_loader.nix
new file mode 100644
index 000000000000..e5b08596ecc4
--- /dev/null
+++ b/pkgs/os-specific/linux/scx/scx_loader.nix
@@ -0,0 +1,40 @@
+{
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "scx-loader";
+  version = "1.1.1";
+
+  cargoHash = "sha256-uX2lCVDa8eAKWi/bj94+JQHoOLll0OjKRHT0EPZELNc=";
+
+  src = fetchFromGitHub {
+    owner = "sched-ext";
+    repo = "scx-loader";
+    tag = "v${version}";
+    hash = "sha256-5OvdtW/Li+ubHDBSKe2ssE9ZyNSCcxNFSJffzxQ9WMk=";
+  };
+
+  postInstall = ''
+    VENDOR_PREFIX="" VENDOR_DATADIR="/share" cargo xtask install --destdir $out
+    rm $out/bin/xtask
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "scx_loader";
+    homepage = "https://github.com/sched-ext/scx-loader";
+    changelog = "https://github.com/sched-ext/scx-loader/releases/tag/v${version}";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    badPlatforms = [ "aarch64-linux" ];
+    maintainers = with lib.maintainers; [
+      name-tar-xz
+      Gliczy
+      michaelBelsanti
+    ];
+  };
+}
