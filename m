From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qwe: init at 0.3.3-a
Date: Tue, 21 Oct 2025 04:19:26 +0000
Message-ID: <454085.patch.a2b880b6fe81@nixpkgs.nixlore.dev>
In-Reply-To: <454085@nixpkgs.nixlore.dev>
References: <454085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454085/commits/a2b880b6fe81446fa7d95e91da791e725b38ad0f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qw/qwe/package.nix | 51 +++++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/qw/qwe/package.nix

diff --git a/pkgs/by-name/qw/qwe/package.nix b/pkgs/by-name/qw/qwe/package.nix
new file mode 100644
index 000000000000..13fca48dd04c
--- /dev/null
+++ b/pkgs/by-name/qw/qwe/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "qwe";
+  version = "0.3.3-a";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mainak55512";
+    repo = "qwe";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1M3b1ae28tvUwSSF8FsNMeYg3KpvcfK6jPc2EehTjR0=";
+  };
+
+  vendorHash = null;
+
+  checkFlags = [
+    # Stale since v0.3.3-a, which removes the stored object on untrack
+    "-skip=^TestStopTracking$"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lightweight, flexible, file-first version/revision control system";
+    longDescription = ''
+      Qwe (pronounced kiwi) makes version control effortless.  Track
+      individual files with precision, group them seamlessly, and
+      commit or revert changes individually or together, all in one
+      lightweight, intuitive tool built for speed and simplicity.
+    '';
+    homepage = "https://github.com/mainak55512/qwe";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "qwe";
+  };
+})
