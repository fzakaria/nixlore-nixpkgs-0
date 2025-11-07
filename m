From: "Rehno Lindeque" <rehno.lindeque@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teetty: init at 0.4.0
Date: Fri, 07 Nov 2025 21:41:00 +0000
Message-ID: <459579.patch.05d30f8e43e0@nixpkgs.nixlore.dev>
In-Reply-To: <459579@nixpkgs.nixlore.dev>
References: <459579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459579/commits/05d30f8e43e09b65d84707fc94e1a3708b68a236
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teetty/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/te/teetty/package.nix

diff --git a/pkgs/by-name/te/teetty/package.nix b/pkgs/by-name/te/teetty/package.nix
new file mode 100644
index 000000000000..afb180446d51
--- /dev/null
+++ b/pkgs/by-name/te/teetty/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "teetty";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "mitsuhiko";
+    repo = "teetty";
+    rev = version;
+    hash = "sha256-L5GlmbscAt6aqt79qq5UAeMeDscvpYUwjJZcSESMVj4=";
+  };
+
+  cargoHash = "sha256-fJ4TgQddr+OrvhSZFWcKyOvwkfBVQODHmq8E7nBOEZk=";
+
+  meta = {
+    description = "A bit like tee, a bit like script, but all with a fake tty. Lets you remote control and watch a process";
+    homepage = "https://github.com/mitsuhiko/teetty";
+    changelog = "https://github.com/mitsuhiko/teetty/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ rehno-lindeque ];
+    mainProgram = "teetty";
+  };
+}
