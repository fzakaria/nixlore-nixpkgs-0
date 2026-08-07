From: "Sana" <88476413+souravsspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nopass: init at 0.2.1
Date: Fri, 07 Aug 2026 20:07:18 +0000
Message-ID: <550299.patch.7fce808bdc94@nixpkgs.nixlore.dev>
In-Reply-To: <550299@nixpkgs.nixlore.dev>
References: <550299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550299/commits/7fce808bdc94fb745985bce807717f2e187e393a
X-GitHub-Login: souravsspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nopass/package.nix | 57 ++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/no/nopass/package.nix

diff --git a/pkgs/by-name/no/nopass/package.nix b/pkgs/by-name/no/nopass/package.nix
new file mode 100644
index 000000000000..50fff2fe932d
--- /dev/null
+++ b/pkgs/by-name/no/nopass/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  stdenv,
+  git,
+  pkg-config,
+  udev,
+  # The FIDO2 security-key slot pulls in a C HID stack. Off by default,
+  # exactly as in Cargo.toml.
+  withSecurityKey ? false,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nopass";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "souravsspace";
+    repo = "nopass";
+    tag = "v${version}";
+    hash = "sha256-b2H7xPI5Nt2Zwe4YGpigvxh/OFfPw5Gq54dRKuB3lU8=";
+  };
+
+  cargoHash = "sha256-zmDWXbcjraMfizO4vYTVeH2gKWbb75FK7vACNV92qzo=";
+
+  cargoBuildFlags = [
+    "--package"
+    "nopass-cli"
+  ];
+  buildFeatures = lib.optional withSecurityKey "security-key";
+
+  nativeBuildInputs = lib.optionals withSecurityKey [ pkg-config ];
+  buildInputs = lib.optionals (withSecurityKey && stdenv.hostPlatform.isLinux) [ udev ];
+
+  # The history and sync tests drive a real git, and every test wants a HOME
+  # of its own to keep away from the one running the build.
+  nativeCheckInputs = [ git ];
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  meta = {
+    description = "Fast, self-contained password manager";
+    longDescription = ''
+      nopass keeps each password in its own age-encrypted file under one
+      directory. Every command that reads or changes the store asks for your
+      master passphrase; reads can reuse a cached one when you opt in.
+    '';
+    homepage = "https://github.com/souravsspace/nopass";
+    changelog = "https://github.com/souravsspace/nopass/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ souravsspace ];
+    mainProgram = "nopass";
+    platforms = lib.platforms.unix;
+  };
+}
