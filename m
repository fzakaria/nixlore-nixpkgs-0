From: "Manuel Mendez" <git@i.m.mmlb.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tokendiff: init at v0.1.1
Date: Tue, 03 Feb 2026 18:01:39 +0000
Message-ID: <486627.patch.df4b7debeba8@nixpkgs.nixlore.dev>
In-Reply-To: <486627@nixpkgs.nixlore.dev>
References: <486627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486627/commits/df4b7debeba8eae75ee2e4f2f61a8e739ac42323
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tokendiff/package.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/to/tokendiff/package.nix

diff --git a/pkgs/by-name/to/tokendiff/package.nix b/pkgs/by-name/to/tokendiff/package.nix
new file mode 100644
index 000000000000..89dcaccacfb3
--- /dev/null
+++ b/pkgs/by-name/to/tokendiff/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "tokendiff";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "dacharyc";
+    repo = "tokendiff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r0o3KViGTHlIcEcgFZO/PwYU4/s7+wGPuk6Crn/y9PU=";
+  };
+
+  vendorHash = "sha256-qGINKmwu0GttbYVMz8CLf9MAOBJZtcSFXsbq392cXBc=";
+
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "Go library/CLI for human-readable diffs";
+    mainProgram = "tokendiff";
+    homepage = "https://github.com/dacharyc/tokendiff";
+    maintainers = [
+      lib.maintainers.mmlb
+    ];
+    license = lib.licenses.mit;
+  };
+})
