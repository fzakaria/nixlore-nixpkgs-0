From: "Evelyn Chance" <6444703+drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cosmic-ext-alternative-startup: init at 0-unstable-2024-11-24
Date: Tue, 02 Dec 2025 22:10:31 +0000
Message-ID: <467290.patch.e2066270ee2b@nixpkgs.nixlore.dev>
In-Reply-To: <467290@nixpkgs.nixlore.dev>
References: <467290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467290/commits/e2066270ee2b7e4487354fe586df639bffd40b24
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-ext-alternative-startup/package.nix

diff --git a/pkgs/by-name/co/cosmic-ext-alternative-startup/package.nix b/pkgs/by-name/co/cosmic-ext-alternative-startup/package.nix
new file mode 100644
index 000000000000..165e13c8b1eb
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-ext-alternative-startup/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cosmic-ext-alternative-startup";
+  version = "0-unstable-2024-11-24";
+
+  src = fetchFromGitHub {
+    owner = "Drakulix";
+    repo = "cosmic-ext-alternative-startup";
+    rev = "8ceda00197c7ec0905cf1dccdc2d67d738e45417";
+    hash = "sha256-0kqn3hZ58uQMl39XXF94yQS1EWmGIK45/JFTAigg/3M=";
+  };
+
+  cargoHash = "sha256-DeMkAG2iINGden0Up013M9mWDN4QHrF+FXoNqpGB+mg=";
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    mainProgram = "cosmic-ext-alternative-startup";
+    description = "Alternative entry point for cosmic-sessions compositor IPC interface";
+    homepage = "https://github.com/Drakulix/cosmic-ext-alternative-startup";
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.teams.cosmic ];
+  };
+})
