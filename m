From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazynmap: init at 0.1.3
Date: Sun, 20 Sep 2026 00:31:40 +0000
Message-ID: <565085.patch.006b86416aee@nixpkgs.nixlore.dev>
In-Reply-To: <565085@nixpkgs.nixlore.dev>
References: <565085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565085/commits/006b86416aee75060b11cfcbda2454a00c72175d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to build complex nmap commands with a TUI

https://github.com/ruiiiijiiiiang/lazynmap
---
 pkgs/by-name/la/lazynmap/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/la/lazynmap/package.nix

diff --git a/pkgs/by-name/la/lazynmap/package.nix b/pkgs/by-name/la/lazynmap/package.nix
new file mode 100644
index 000000000000..e81d2b635df0
--- /dev/null
+++ b/pkgs/by-name/la/lazynmap/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  nix-update-script,
+  nmap,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lazynmap";
+  version = "0.1.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ruiiiijiiiiang";
+    repo = "lazynmap";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gMD3t3lh2c9+l1ZhtWC+RJccLeMrcUpMKIEw5gD9phY=";
+  };
+
+  cargoHash = "sha256-7MDMwkswqk7L8C+Rz3J8G/lygUCbAOf/sSN95OQuB3o=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postFixup = ''
+    wrapProgram $out/bin/lazynmap --prefix PATH : ${lib.makeBinPath [ nmap ]}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to build complex nmap commands with a TUI";
+    homepage = "https://github.com/ruiiiijiiiiang/lazynmap";
+    changelog = "https://github.com/ruiiiijiiiiang/lazynmap/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "lazynmap";
+  };
+})
