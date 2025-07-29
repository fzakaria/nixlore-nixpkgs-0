From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitchat-tui: init at 0.1.0
Date: Tue, 29 Jul 2025 01:11:27 +0000
Message-ID: <429235.patch.cf09556cb329@nixpkgs.nixlore.dev>
In-Reply-To: <429235@nixpkgs.nixlore.dev>
References: <429235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429235/commits/cf09556cb329763e4909ff3bd0b30e5101dada0c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitchat-tui/package.nix | 44 +++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/bi/bitchat-tui/package.nix

diff --git a/pkgs/by-name/bi/bitchat-tui/package.nix b/pkgs/by-name/bi/bitchat-tui/package.nix
new file mode 100644
index 000000000000..9dfafb1ac498
--- /dev/null
+++ b/pkgs/by-name/bi/bitchat-tui/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  dbus,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bitchat-tui";
+  version = "0.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vaibhav-mattoo";
+    repo = "bitchat-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dk2VGXoOjs+cT8yKIsdhPSi8RG5WGN3Bi97ZW2dXQfA=";
+  };
+
+  cargoHash = "sha256-ynV/VGSDCCE06uOpNwBhb8wPgriS3KbVeTOnnn75u7U=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ dbus ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Secure, anonymous, P2P Bluetooth chat in your terminal.";
+    longDescription = ''
+      A modern Terminal User Interface (TUI) client for BitChat, a
+      secure, anonymous, and peer-to-peer chat protocol that runs over
+      Bluetooth Low Energy (BLE). Communicate completely off-grid with
+      end-to-end encryption, public channels, and direct messaging,
+      all from your terminal.
+    '';
+    homepage = "https://github.com/vaibhav-mattoo/bitchat-tui";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "bitchat-tui";
+  };
+})
