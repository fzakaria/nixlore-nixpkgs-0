From: "Simon" <175155691+Simon-Weij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] concord-tui: init at 2.2.2
Date: Fri, 29 May 2026 14:48:43 +0000
Message-ID: <525608.patch.12c24e84fd56@nixpkgs.nixlore.dev>
In-Reply-To: <525608@nixpkgs.nixlore.dev>
References: <525608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525608/commits/12c24e84fd561540ba6dc7dba7fbf706a0bcb18a
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/concord-tui/package.nix | 46 +++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/co/concord-tui/package.nix

diff --git a/pkgs/by-name/co/concord-tui/package.nix b/pkgs/by-name/co/concord-tui/package.nix
new file mode 100644
index 000000000000..b6b1e5b95d29
--- /dev/null
+++ b/pkgs/by-name/co/concord-tui/package.nix
@@ -0,0 +1,46 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  alsa-lib,
+  cmake,
+  opus,
+  lib,
+  stdenv,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "concord-tui";
+  version = "2.2.2";
+
+  src = fetchFromGitHub {
+    owner = "chojs23";
+    repo = "concord";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oKaP5ff19RYg73LsilD1Hxaz7nSr8QK/08jM1TylbWU=";
+  };
+
+  cargoHash = "sha256-jJkAXzmZAUHLIO2uVeR3KNTBYAnp31m49mk66/lKHHY=";
+
+  buildInputs = [
+    opus
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+  ];
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Feature-rich TUI client for Discord, written in Rust";
+    homepage = "https://github.com/chojs23/concord";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ Simon-Weij ];
+    mainProgram = "concord";
+  };
+})
