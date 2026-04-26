From: "Renna Z." <is@renna.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] truehdd: init at 0.4.0
Date: Sun, 26 Apr 2026 02:33:19 +0000
Message-ID: <513562.patch.af8c77ada1e3@nixpkgs.nixlore.dev>
In-Reply-To: <513562@nixpkgs.nixlore.dev>
References: <513562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513562/commits/af8c77ada1e3afe0a1c89c2fde216db0e02e8dc0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ae863db967eb87b1a4816f54ec7763eb7b5c60e0)
---
 pkgs/by-name/tr/truehdd/package.nix | 36 +++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/tr/truehdd/package.nix

diff --git a/pkgs/by-name/tr/truehdd/package.nix b/pkgs/by-name/tr/truehdd/package.nix
new file mode 100644
index 000000000000..2497cb17ad87
--- /dev/null
+++ b/pkgs/by-name/tr/truehdd/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "truehdd";
+  version = "0.4.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "truehdd";
+    repo = "truehdd";
+    tag = finalAttrs.version;
+    hash = "sha256-PhJWtiYtELNkpnhI9e6tv3zFsSJnIYhu2eSy7RyReUE=";
+  };
+
+  cargoHash = "sha256-UvHdFtdkQPySEpCZ31n25jfvCsf7ETA7SVSR+/WfEM8=";
+
+  env.VERGEN_GIT_DESCRIBE = finalAttrs.version;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tools for inspecting and decoding Dolby TrueHD bitstreams";
+    homepage = "https://github.com/truehdd/truehdd";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      Renna42
+    ];
+    mainProgram = "truehdd";
+    platforms = lib.platforms.all;
+  };
+})
