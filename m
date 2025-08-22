From: "iamanaws" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newdoc: init at 2.18.5
Date: Fri, 22 Aug 2025 03:35:39 +0000
Message-ID: <435757.patch.d20002edcd95@nixpkgs.nixlore.dev>
In-Reply-To: <435757@nixpkgs.nixlore.dev>
References: <435757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435757/commits/d20002edcd95d3b1d6874288db06bff17b10a383
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newdoc/package.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ne/newdoc/package.nix

diff --git a/pkgs/by-name/ne/newdoc/package.nix b/pkgs/by-name/ne/newdoc/package.nix
new file mode 100644
index 000000000000..8d6287da76b1
--- /dev/null
+++ b/pkgs/by-name/ne/newdoc/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "newdoc";
+  version = "2.18.5";
+
+  src = fetchFromGitHub {
+    owner = "redhat-documentation";
+    repo = "newdoc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oBPF2uN8YketMBmUTRwVLiQ4p1bA48j+9bTcfGTt+os=";
+  };
+
+  cargoHash = "sha256-9rpzmrSXqXs9JHi2eupqGUJKc8wWKxAWWoo8VtMauzg=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Generate pre-populated module files formatted with AsciiDoc";
+    homepage = "https://redhat-documentation.github.io/newdoc/";
+    downloadPage = "https://github.com/redhat-documentation/newdoc";
+    changelog = "https://github.com/redhat-documentation/newdoc/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ iamanaws ];
+    mainProgram = "newdoc";
+  };
+})
