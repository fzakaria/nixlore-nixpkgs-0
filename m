From: "BeLeap" <beleap@beleap.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kmp-lsp: init at 0.20.0
Date: Mon, 08 Jun 2026 05:48:07 +0000
Message-ID: <529396.patch.644b43a307ea@nixpkgs.nixlore.dev>
In-Reply-To: <529396@nixpkgs.nixlore.dev>
References: <529396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529396/commits/644b43a307ea6f833c15ecba0ea1ac1e5fdf6e73
X-GitHub-Login: BeLeap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  6 ++++
 pkgs/by-name/km/kmp-lsp/package.nix | 45 +++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/km/kmp-lsp/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6d0c3f8174b3..66b8a6afcd01 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3181,6 +3181,12 @@
     github = "beeb";
     githubId = 703631;
   };
+  BeLeap = {
+    name = "Changseo Jang";
+    email = "beleap@beleap.dev";
+    github = "BeLeap";
+    githubId = 46488521;
+  };
   bellackn = {
     name = "Nico Bellack";
     email = "blcknc@pm.me";
diff --git a/pkgs/by-name/km/kmp-lsp/package.nix b/pkgs/by-name/km/kmp-lsp/package.nix
new file mode 100644
index 000000000000..937145b46b04
--- /dev/null
+++ b/pkgs/by-name/km/kmp-lsp/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  fd,
+  ripgrep,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "kmp-lsp";
+  version = "0.20.0";
+
+  src = fetchFromGitHub {
+    owner = "Hessesian";
+    repo = "kmp-lsp";
+    tag = "v${version}";
+    hash = "sha256-78ooVOoySdMZAhgpDJZjqEaOEIzSPZ1mC2M79OSCt4o=";
+  };
+
+  cargoHash = "sha256-28SAdHRlOMyMgPfYzYtjfqPDCcei4uPk0X/mc4SIeYM=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  nativeCheckInputs = [
+    fd
+    ripgrep
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/kmp-lsp \
+      --prefix PATH : ${lib.makeBinPath [
+        fd
+        ripgrep
+      ]}
+  '';
+
+  meta = {
+    description = "Fast, low-memory LSP server for Kotlin, Java, and Swift";
+    homepage = "https://github.com/Hessesian/kmp-lsp";
+    mainProgram = "kmp-lsp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ BeLeap ];
+  };
+}
