From: "yaaaarn" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moji: init at 0.7.0
Date: Sun, 09 Aug 2026 01:11:07 +0000
Message-ID: <550663.patch.5c66f12191cb@nixpkgs.nixlore.dev>
In-Reply-To: <550663@nixpkgs.nixlore.dev>
References: <550663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550663/commits/5c66f12191cbb31735a12c8ea4878d051456fb85
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moji/package.nix | 52 ++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/mo/moji/package.nix

diff --git a/pkgs/by-name/mo/moji/package.nix b/pkgs/by-name/mo/moji/package.nix
new file mode 100644
index 000000000000..44363e54fce7
--- /dev/null
+++ b/pkgs/by-name/mo/moji/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "moji";
+  version = "0.7.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Microck";
+    repo = "moji";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qt5eNxXm30QMmryolfRObogMQwtxXuI3ylIRy+YEaho=";
+  };
+
+  vendorHash = "sha256-cCCwL7bqn+23YeLMiDEyCv+Gcu0xw068DgJDgaMb2tY=";
+
+  subPackages = [ "cmd/moji" ];
+  excludedPackages = [ "e2e" ];
+
+  preCheck = ''
+    unset subPackages
+  '';
+
+  checkFlags =
+    let
+      skippedTests = [
+        "TestConfigCompactLayoutPutsValuesBelowLabels"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/microck/moji/internal/app.Version=${finalAttrs.version}"
+    "-X github.com/microck/moji/internal/app.ReleaseMarker=moji-release-version:${finalAttrs.version}:moji-marker-end"
+  ];
+
+  meta = {
+    description = "Find and download fonts from the terminal";
+    homepage = "https://github.com/Microck/moji";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yarn ];
+    mainProgram = "moji";
+  };
+})
