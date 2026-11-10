From: =?utf-8?q?Pedro_Andr=C3=A9?= <pedro@ndre.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gickup: init at 0.10.47
Date: Tue, 10 Nov 2026 19:35:19 +0000
Message-ID: <586341.patch.34069a4b046e@nixpkgs.nixlore.dev>
In-Reply-To: <586341@nixpkgs.nixlore.dev>
References: <586341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586341/commits/34069a4b046e2733cd58c377079260b3226e9ff6
X-GitHub-Login: PedroSAndre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-introduce gickup on the latest 0.10.47 version. It was originally
dropped on version 0.10.45 by PR #583752, commit `c9ac27bfb5a6 (gickup:
drop)`.

The package file is kept very close to the one that was dropped. The
expected changes to version, source hash and vendor hash were performed.
__structuredAttrs was also enabled, as required for new packages.

The only remaining changes were making pedrosandre the maintainer and
adding git to the native check inputs, since git is now required for one
of the gickup build tests to pass (TestBackupGitHubAppPushCredential,
new since 0.10.45).

Diff: https://github.com/cooperspencer/gickup/compare/v0.10.45...v0.10.47

Signed-off-by: Pedro André <pedro@ndre.pt>
---
 pkgs/by-name/gi/gickup/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/gi/gickup/package.nix

diff --git a/pkgs/by-name/gi/gickup/package.nix b/pkgs/by-name/gi/gickup/package.nix
new file mode 100644
index 000000000000..99cf2a9cbf94
--- /dev/null
+++ b/pkgs/by-name/gi/gickup/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  git,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gickup";
+  version = "0.10.47";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cooperspencer";
+    repo = "gickup";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Wa5G7As/eoRytyojsUSciKkVtJ3SoamyZy5t1vd/WBE=";
+  };
+
+  vendorHash = "sha256-MF5nvbtJBJSZ7y1o3dH2F8dcdNJP+cogV1q5b0o9NcM=";
+
+  ldflags = [ "-X main.version=${finalAttrs.version}" ];
+
+  nativeCheckInputs = [ git ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to backup repositories";
+    homepage = "https://github.com/cooperspencer/gickup";
+    changelog = "https://github.com/cooperspencer/gickup/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ pedrosandre ];
+    mainProgram = "gickup";
+    license = lib.licenses.asl20;
+  };
+})
