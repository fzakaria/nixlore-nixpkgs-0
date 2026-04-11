From: "ManUtopiK" <emmanuel.salomon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maski: init at 0.1.0
Date: Sat, 11 Apr 2026 11:47:13 +0000
Message-ID: <508945.patch.91911e7ecddb@nixpkgs.nixlore.dev>
In-Reply-To: <508945@nixpkgs.nixlore.dev>
References: <508945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508945/commits/91911e7ecddbc4d49f93ff525afe186020af6c6c
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maski/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ma/maski/package.nix

diff --git a/pkgs/by-name/ma/maski/package.nix b/pkgs/by-name/ma/maski/package.nix
new file mode 100644
index 000000000000..e6f14c0d072b
--- /dev/null
+++ b/pkgs/by-name/ma/maski/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "maski";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "ManUtopiK";
+    repo = "maski";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-NLao3RtN+1/Mb/SnP+WA0fYa6pu/+5wyTOwlWp0BAbQ=";
+  };
+
+  cargoHash = "sha256-CnoXPGn0n8SiAkEFZq6xrbiNDx/jOAIh2/w42l1Zfb0=";
+
+  meta = {
+    description = "Interactive TUI for mask — browse and run maskfile commands with fuzzy search";
+    homepage = "https://github.com/ManUtopiK/maski";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ManUtopiK ];
+    mainProgram = "maski";
+    platforms = lib.platforms.unix;
+  };
+})
