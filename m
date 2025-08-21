From: "Jono Chang" <j.g.chang@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doxx: init at unstable-2025-08-19
Date: Thu, 21 Aug 2025 11:10:58 +0000
Message-ID: <435546.patch.f67929f0b4f7@nixpkgs.nixlore.dev>
In-Reply-To: <435546@nixpkgs.nixlore.dev>
References: <435546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435546/commits/f67929f0b4f7d13773cbee41b5c595b7d372d321
X-GitHub-Login: jonochang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream: bgreenwell/doxx@ccb40798
- Rust/TUI .docx viewer with search and export
- Enable checks; vendor Cargo deps

Tested:
- aarch64-darwin: builds, runs --help and export to markdown
---
 pkgs/tools/text/doxx/default.nix | 41 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/tools/text/doxx/default.nix

diff --git a/pkgs/tools/text/doxx/default.nix b/pkgs/tools/text/doxx/default.nix
new file mode 100644
index 000000000000..38e795642443
--- /dev/null
+++ b/pkgs/tools/text/doxx/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, rustPlatform
+, pkg-config
+, xorg
+, wayland
+, libxkbcommon
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "doxx";
+  # Pin to a known-good commit until upstream publishes releases.
+  # (Aug 19, 2025: fix multilevel lists and numbered headings; see upstream changelog)
+  # https://github.com/bgreenwell/doxx/commit/ccb407983be5f7da44f8576955e3c115a6da0c9b
+  version = "unstable-2025-08-19";
+
+  src = fetchFromGitHub {
+    owner = "bgreenwell";
+    repo = "doxx";
+    rev = "ccb407983be5f7da44f8576955e3c115a6da0c9b";
+    sha256 = "sha256-RtB+CD7nd2AwMhZZAv7RWw0xOnJG1Twjm7HYM0cHQso=";
+  };
+
+  cargoLock = {
+    lockFile = "${src}/Cargo.lock";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Terminal-native .docx viewer with TUI, search, table rendering, and export";
+    homepage = "https://github.com/bgreenwell/doxx";
+    license = licenses.mit;
+    mainProgram = "doxx";
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ jonochang ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c07c270e111d..1caaf53a0684 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2732,6 +2732,8 @@ with pkgs;
 
   dotnetfx40 = callPackage ../development/libraries/dotnetfx40 { };
 
+  doxx = callPackage ../tools/text/doxx { };
+
   drone = callPackage ../development/tools/continuous-integration/drone { };
   drone-oss = callPackage ../development/tools/continuous-integration/drone {
     enableUnfree = false;
