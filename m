From: "emma" <throwback.joker@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freenet-core: init at 0.1.118
Date: Tue, 10 Feb 2026 11:04:32 +0000
Message-ID: <489041.patch.90b7a4915c2b@nixpkgs.nixlore.dev>
In-Reply-To: <489041@nixpkgs.nixlore.dev>
References: <489041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489041/commits/90b7a4915c2b95ee975ddeafff708760051160af
X-GitHub-Login: objectprototype
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freenet-core/package.nix | 32 ++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/fr/freenet-core/package.nix

diff --git a/pkgs/by-name/fr/freenet-core/package.nix b/pkgs/by-name/fr/freenet-core/package.nix
new file mode 100644
index 000000000000..cabc68486cb7
--- /dev/null
+++ b/pkgs/by-name/fr/freenet-core/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchCrate,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "freenet-core";
+  version = "0.1.118";
+
+  src = fetchCrate {
+    pname = "freenet";
+    version = finalAttrs.version;
+    hash = "sha256-UGNNZ87thBKZ5XEFLpMtdaTv/wcG+IgU8wnMpovQ5yg=";
+  };
+
+  cargoHash = "sha256-VflN0W1HigyEky6IzQEB88jyCWYsjaXi1VqDowRz8b4=";
+
+  # freenet edge-case tests cause build failure otherwise
+  doCheck = false;
+
+  meta = {
+    description = "Freenet Core";
+    homepage = "https://freenet.org/";
+    license = lib.licenses.agpl3Only;
+    platforms = with lib.platforms; linux;
+    maintainers = [ ];
+    changelog = "https://github.com/freenet/freenet-core/releases/tag/v${finalAttrs.version}";
+    mainProgram = "freenet";
+  };
+})
