From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] dtui: init at 3.0.1
Date: Sat, 29 Nov 2025 13:02:06 +0000
Message-ID: <466258.patch.faf321dcba7c@nixpkgs.nixlore.dev>
In-Reply-To: <466258@nixpkgs.nixlore.dev>
References: <466258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466258/commits/faf321dcba7cff02cd82057b1eadf3de7014ba8c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtui/package.nix | 39 ++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/dt/dtui/package.nix

diff --git a/pkgs/by-name/dt/dtui/package.nix b/pkgs/by-name/dt/dtui/package.nix
new file mode 100644
index 000000000000..fb4e4deea29d
--- /dev/null
+++ b/pkgs/by-name/dt/dtui/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "dtui";
+  version = "3.0.1";
+
+  src = fetchFromGitHub {
+    owner = "Troels51";
+    repo = "dtui";
+    tag = "v${version}";
+    hash = "sha256-bAg9FFoKXb6YClNQRhR7Z/MhnPkJ8r7/xM6SghaH2hU=";
+  };
+
+  cargoHash = "sha256-qiFxN0bG3pUWOKKM0gHMmxjZZvqZXYYDeUuRI/V9YbM=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "dBus TUI for introspecting your current dbus session/system";
+    mainProgram = "dtui";
+    homepage = "https://github.com/Troels51/dtui";
+    changelog = "https://github.com/Troels51/dtui/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ gaelj ];
+  };
+}
