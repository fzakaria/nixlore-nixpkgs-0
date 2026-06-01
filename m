From: "Maxim Schuwalow" <maxim.schuwalow@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logsonic: init at 1.4.0
Date: Mon, 01 Jun 2026 18:40:17 +0000
Message-ID: <526824.patch.26afcb8656f4@nixpkgs.nixlore.dev>
In-Reply-To: <526824@nixpkgs.nixlore.dev>
References: <526824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526824/commits/26afcb8656f4c37e71b8dba42a1d7d977253b3f1
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logsonic/frontend.nix | 27 +++++++++++++
 pkgs/by-name/lo/logsonic/package.nix  | 56 +++++++++++++++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/lo/logsonic/frontend.nix
 create mode 100644 pkgs/by-name/lo/logsonic/package.nix

diff --git a/pkgs/by-name/lo/logsonic/frontend.nix b/pkgs/by-name/lo/logsonic/frontend.nix
new file mode 100644
index 000000000000..12c798e94a78
--- /dev/null
+++ b/pkgs/by-name/lo/logsonic/frontend.nix
@@ -0,0 +1,27 @@
+{
+  buildNpmPackage,
+  src,
+  version,
+}:
+
+buildNpmPackage {
+  pname = "logsonic-frontend";
+  inherit version src;
+
+  npmDepsHash = "sha256-mZlv6mREFajOcTuUhVZqYEiDKAhB8gdXMU+LgjH4ILQ=";
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  sourceRoot = "source/frontend";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r dist $out/
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/lo/logsonic/package.nix b/pkgs/by-name/lo/logsonic/package.nix
new file mode 100644
index 000000000000..338d2d47fd50
--- /dev/null
+++ b/pkgs/by-name/lo/logsonic/package.nix
@@ -0,0 +1,56 @@
+{
+  buildGoModule,
+  callPackage,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "logsonic";
+  version = "1.4.0";
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "logsonic";
+    repo = "logsonic";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2BFmXxEVPdojH2p0dwijFk4vLFBEp8QWvB/WssBHFlk=";
+  };
+
+  frontend = callPackage ./frontend.nix {
+    inherit (finalAttrs) version src;
+  };
+
+  modRoot = "backend";
+
+  vendorHash = "sha256-E5lJcYBHeAWr4V+zyDQSn4N7tpNcvtQyRwft+n+42yY=";
+
+  preBuild = ''
+    mkdir -p pkg/static
+    cp -r ${finalAttrs.frontend}/dist pkg/static/
+  '';
+
+  passthru = {
+    inherit (finalAttrs) frontend;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "frontend"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Desktop-first log analytics application";
+    homepage = "https://github.com/logsonic/logsonic";
+    changelog = "https://github.com/logsonic/logsonic/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "logsonic";
+    maintainers = with lib.maintainers; [ mschuwalow ];
+    platforms = lib.platforms.unix;
+  };
+})
