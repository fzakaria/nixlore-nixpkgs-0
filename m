From: "GitanElyon" <gitanelyon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qst: init at 0.10.0
Date: Thu, 02 Jul 2026 04:37:15 +0000
Message-ID: <537663.patch.d1020fbd64ee@nixpkgs.nixlore.dev>
In-Reply-To: <537663@nixpkgs.nixlore.dev>
References: <537663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537663/commits/d1020fbd64ee57a39e60c4988e2ba45e67483bcd
X-GitHub-Login: GitanElyon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qs/qst/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/qs/qst/package.nix

diff --git a/pkgs/by-name/qs/qst/package.nix b/pkgs/by-name/qs/qst/package.nix
new file mode 100644
index 000000000000..5bd066f0acd7
--- /dev/null
+++ b/pkgs/by-name/qs/qst/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "qst";
+  version = "0.10.0";
+  __structuredAttrs = true;
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-IgSgozX1HHp3oK8iFUEOxJ0XWiXrKaj9N3i8yrPq/zs=";
+  };
+
+  cargoHash = "sha256-FyHO5rA2Wh8ztPOd5qpTKQJEjAjtEdEkVY923kXuYsY=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A Community Driven CLI Quick Script Tool";
+    homepage = "https://github.com/GitanElyon/qst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GitanElyon ];
+    mainProgram = "qst";
+  };
+})
