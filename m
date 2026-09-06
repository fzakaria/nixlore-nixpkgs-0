From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sing-box-dashboard: init at 0-unstable-2026-09-03
Date: Sun, 06 Sep 2026 13:21:42 +0000
Message-ID: <560545.patch.ea31f400fbee@nixpkgs.nixlore.dev>
In-Reply-To: <560545@nixpkgs.nixlore.dev>
References: <560545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560545/commits/ea31f400fbee71dfb4ccc0051e4eeef26c139d43
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/si/sing-box-dashboard/package.nix | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/si/sing-box-dashboard/package.nix

diff --git a/pkgs/by-name/si/sing-box-dashboard/package.nix b/pkgs/by-name/si/sing-box-dashboard/package.nix
new file mode 100644
index 000000000000..6bf2ba536aac
--- /dev/null
+++ b/pkgs/by-name/si/sing-box-dashboard/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+
+  # nativeBuildInputs
+  pnpm_11,
+  pnpmConfigHook,
+}:
+let
+  pnpm = pnpm_11;
+in
+buildNpmPackage (finalAttrs: {
+  pname = "sing-box-dashboard";
+  version = "0-unstable-2026-09-03";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "SagerNet";
+    repo = "sing-box-dashboard";
+    rev = "c4c39ac92c74a76664d43ecc5d3213f6182c7cf2";
+    fetchSubmodules = true;
+    hash = "sha256-UMyBUBC1v3106Y0ZkIIlo7DdsKhd43BTx5KC47GzK3g=";
+  };
+
+  npmDeps = null;
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-MCld/J2LBtAz2bS00ICjCQN/QPXlLDKwzEGtFwlEl8c=";
+  };
+
+  nativeBuildInputs = [ pnpm ];
+  npmConfigHook = pnpmConfigHook;
+
+  preBuild = ''
+    npm run generate
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r dist/. $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Web dashboard for sing-box";
+    homepage = "https://github.com/SagerNet/sing-box-dashboard";
+    downloadPage = "https://github.com/SagerNet/sing-box-dashboard";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ prince213 ];
+  };
+})
