From: "QuietSeeker" <123584613+QuietSeeker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ducker: init at 0.5.4
Date: Sat, 25 Oct 2025 11:45:53 +0000
Message-ID: <455513.patch.6101630b25a9@nixpkgs.nixlore.dev>
In-Reply-To: <455513@nixpkgs.nixlore.dev>
References: <455513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455513/commits/6101630b25a974d6a6987a4ddd90fa5042d92018
X-GitHub-Login: QuietSeeker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/ducker/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/du/ducker/package.nix

diff --git a/pkgs/by-name/du/ducker/package.nix b/pkgs/by-name/du/ducker/package.nix
new file mode 100644
index 000000000000..28dd0424dc6f
--- /dev/null
+++ b/pkgs/by-name/du/ducker/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "ducker";
+  version = "0.5.4";
+
+  src = fetchFromGitHub {
+    owner = "robertpsoane";
+    repo = "ducker";
+    tag = "v${version}";
+    sha256 = "sha256-I2lAJY+lB7COwo1Sk70/CUl6xfAGGy7qEl4U69Tx4wI";
+  };
+
+  cargoHash = "sha256-lvIKIkPIFz3RKyoEFCCH9u5yBSC8Q1QocfGfQvqBUYI=";
+
+  meta = {
+    description = "Terminal app for managing docker containers, inspired by K9s";
+    homepage = "https://github.com/robertpsoane/ducker";
+    changelog = "https://github.com/robertpsoane/ducker/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    mainProgram = "ducker";
+    platforms = with lib.platforms; unix ++ windows;
+    maintainers = with lib.maintainers; [ anas ];
+  };
+}
