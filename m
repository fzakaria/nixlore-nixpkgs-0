From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termirs: init at 0.2.0
Date: Mon, 20 Oct 2025 07:05:07 +0000
Message-ID: <453751.patch.f012a21caf3a@nixpkgs.nixlore.dev>
In-Reply-To: <453751@nixpkgs.nixlore.dev>
References: <453751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453751/commits/f012a21caf3a41271b944953bc43b5156f0bc677
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termirs/package.nix | 46 +++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/te/termirs/package.nix

diff --git a/pkgs/by-name/te/termirs/package.nix b/pkgs/by-name/te/termirs/package.nix
new file mode 100644
index 000000000000..07bd45beed49
--- /dev/null
+++ b/pkgs/by-name/te/termirs/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenvNoCC,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "termirs";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "caelansar";
+    repo = "termirs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yQ9WmvnIJJHhhXNTHZeHGz2uYVAxuFPf2U1WzybjJqU=";
+  };
+
+  cargoHash = "sha256-J/TgFi0iyhaj9/aF3Gd46PNq/QE+hQfF2YawbJf/5AA=";
+
+  passthru.updateScript = nix-update-script { };
+
+  # Try to access network stack in sandboxed darwin
+  checkFlags = lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+    "--skip=async_ssh_client::tests::test_connect_embedded_server"
+    "--skip=async_ssh_client::tests::test_port_forwarding"
+    "--skip=async_ssh_client::tests::test_port_forwarding_recovers_after_session_drop"
+    "--skip=async_ssh_client::tests::test_sftp_receive_large_file"
+    "--skip=async_ssh_client::tests::test_sftp_send_large_file"
+    "--skip=async_ssh_client::tests::test_sftp_send_receive_roundtrip"
+  ];
+
+  meta = {
+    description = "Modern async SSH terminal client built with Rust and Ratatui";
+    longDescription = ''
+      TermiRs provides a fast, secure, and user-friendly terminal
+      interface for managing SSH connections with advanced features
+      like secure file transfers and encrypted configuration storage.
+    '';
+    homepage = "https://github.com/caelansar/termirs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "termirs";
+  };
+})
