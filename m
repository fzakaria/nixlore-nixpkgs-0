From: "notzorua" <zzzzoroa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bootcheck: init at 0.6.1
Date: Tue, 18 Aug 2026 21:17:42 +0000
Message-ID: <554066.patch.6b19ea46d1ff@nixpkgs.nixlore.dev>
In-Reply-To: <554066@nixpkgs.nixlore.dev>
References: <554066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554066/commits/6b19ea46d1fffaed59af6434cd97ca38e32448eb
X-GitHub-Login: notzorua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootcheck/package.nix | 43 +++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/bo/bootcheck/package.nix

diff --git a/pkgs/by-name/bo/bootcheck/package.nix b/pkgs/by-name/bo/bootcheck/package.nix
new file mode 100644
index 000000000000..cd7366f348f9
--- /dev/null
+++ b/pkgs/by-name/bo/bootcheck/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "bootcheck";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "notzorua";
+    repo = "bootcheck";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-avBjw3qGdiD9lVFXp2sJayHTplDtLDdalmsHqSC6d0E=";
+  };
+
+  vendorHash = null;
+
+  __structuredAttrs = true;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Check whether a NixOS machine will boot before rebooting it";
+    longDescription = ''
+      Verifies that the kernels referenced by the GRUB menu exist on the EFI
+      system partition, that the bootloader entry is still present and first in
+      the UEFI boot order, that the menu boots the system that was actually
+      built, that the partition has room left, and that no files are left behind
+      by bootloaders no longer in use.
+    '';
+    homepage = "https://github.com/notzorua/bootcheck";
+    changelog = "https://github.com/notzorua/bootcheck/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ notzorua ];
+    mainProgram = "bootcheck";
+    platforms = lib.platforms.linux;
+  };
+})
