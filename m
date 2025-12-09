From: "Romain Paquet" <rpqt@rpqt.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goldentests: init at 1.4.1
Date: Tue, 09 Dec 2025 21:40:57 +0000
Message-ID: <469410.patch.c8abee8e75f5@nixpkgs.nixlore.dev>
In-Reply-To: <469410@nixpkgs.nixlore.dev>
References: <469410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469410/commits/c8abee8e75f5bd5bbc9531d4f70755a7da63832d
X-GitHub-Login: rpqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goldentests/package.nix | 35 +++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/go/goldentests/package.nix

diff --git a/pkgs/by-name/go/goldentests/package.nix b/pkgs/by-name/go/goldentests/package.nix
new file mode 100644
index 000000000000..c3bb08601817
--- /dev/null
+++ b/pkgs/by-name/go/goldentests/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  python3,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "goldentests";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "jfecher";
+    repo = "golden-tests";
+    rev = "2d15f0bad8c808f09d7a632e17a1653ae94d5c04";
+    hash = "sha256-JLejQaYttwdA95rUv3+mRYu+oIMv9ov0gD2HT0vJ3gQ=";
+  };
+
+  cargoHash = "sha256-DxqtCvFnP/+13x5ZHq0np3AasbtyYPMkdvn9+amDDTo=";
+
+  buildFeatures = [ "binary" ];
+
+  nativeBuildInputs = [
+    python3 # used in tests
+  ];
+
+  meta = {
+    description = "A golden file testing CLI";
+    mainProgram = "goldentests";
+    homepage = "https://github.com/jfecher/golden-tests";
+    changelog = "https://github.com/jfecher/golden-tests/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rpqt ];
+    platforms = lib.platforms.unix;
+  };
+}
