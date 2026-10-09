From: "Kyle Huang" <kyle@thekylehuang.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rgfw: init at 1.8.1
Date: Fri, 09 Oct 2026 13:13:35 +0000
Message-ID: <572123.patch.219ae405ce16@nixpkgs.nixlore.dev>
In-Reply-To: <572123@nixpkgs.nixlore.dev>
References: <572123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572123/commits/219ae405ce16170ffed5c0f4bb9658947b7b92c0
X-GitHub-Login: thekylehuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rg/rgfw/package.nix | 58 ++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/rg/rgfw/package.nix

diff --git a/pkgs/by-name/rg/rgfw/package.nix b/pkgs/by-name/rg/rgfw/package.nix
new file mode 100644
index 000000000000..88652970df77
--- /dev/null
+++ b/pkgs/by-name/rg/rgfw/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  copyPkgconfigItems,
+  makePkgconfigItem,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "rgfw";
+  version = "1.8.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ColleagueRiley";
+    repo = "RGFW";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-QHgs1JVv+aCs9HOd7leTS7fmKNN4uaoYgb67rZZVncA=";
+  };
+
+  nativeBuildInputs = [ copyPkgconfigItems ];
+
+  pkgconfigItems = [
+    (makePkgconfigItem rec {
+      name = "rgfw";
+      inherit (finalAttrs) version;
+      inherit (finalAttrs.meta) description;
+      cflags = [ "-I${variables.includedir}" ];
+      variables = rec {
+        prefix = "${placeholder "out"}";
+        includedir = "${prefix}/include";
+      };
+    })
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 RGFW.h $out/include/RGFW.h
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A lightweight single-header cross-platform library for general windowing";
+    homepage = "https://github.com/ColleagueRiley/RGFW";
+    changelog = "https://github.com/ColleagueRiley/RGFW/blob/${finalAttrs.src.rev}/CHANGELOG";
+    license = lib.licenses.zlib;
+    maintainers = with lib.maintainers; [ thekylehuang ];
+    platforms = lib.platforms.all;
+  };
+})
