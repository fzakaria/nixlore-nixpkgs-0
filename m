From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/56] fluxer-admin: init at 2026.930.143634
Date: Wed, 14 Oct 2026 17:10:30 +0000
Message-ID: <574069.patch.452510984f03@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/452510984f0373b7d80111b8e1be7123cc6f814f
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/admin.nix   | 46 ++++++++++++++++++++++++
 pkgs/servers/web-apps/fluxer/default.nix |  4 +++
 pkgs/top-level/all-packages.nix          |  2 ++
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/servers/web-apps/fluxer/admin.nix
 create mode 100644 pkgs/servers/web-apps/fluxer/default.nix

diff --git a/pkgs/servers/web-apps/fluxer/admin.nix b/pkgs/servers/web-apps/fluxer/admin.nix
new file mode 100644
index 000000000000..e18b2999ed96
--- /dev/null
+++ b/pkgs/servers/web-apps/fluxer/admin.nix
@@ -0,0 +1,46 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  tailwindcss_4,
+  cacert,
+  lib,
+}:
+let
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fluxer-admin";
+  version = "2026.930.143634";
+
+  src = fetchFromGitHub {
+    owner = "fluxerapp";
+    repo = "fluxer";
+    tag = "${finalAttrs.pname}@${finalAttrs.version}";
+    hash = "sha256-88o4InXE0MgnjjaTJchPIsmlmj8/scQZOSC3GqJ++II=";
+  };
+
+  nativeBuildInputs = [
+    cacert
+    tailwindcss_4
+  ];
+
+  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
+
+  buildAndTestSubdir = "fluxer_admin";
+
+  # Required for the tests in https://github.com/fluxerapp/fluxer/blob/dfdfffe5de0662eb1fab9b1cc0208748825ff3eb/fluxer_admin/src/templates/components/tooltip.rs
+  checkType = "debug";
+
+  # TODO patch build script instead
+  preBuild = ''
+    mkdir -p node_modules/.bin
+    ln -s ${lib.getExe tailwindcss_4} node_modules/.bin/tailwindcss
+  '';
+
+  meta = {
+    description = "Admin console for Fluxer, a free and open source instant messaging and VoIP chat app";
+    license = lib.licenses.agpl3Only;
+    homepage = "https://github.com/fluxerapp/fluxer";
+    maintainers = [ lib.maintainers.strangeglyph ];
+    mainProgram = "fluxer-admin";
+  };
+})
diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix
new file mode 100644
index 000000000000..0237d1ec9cb8
--- /dev/null
+++ b/pkgs/servers/web-apps/fluxer/default.nix
@@ -0,0 +1,4 @@
+{ callPackage, ... }:
+{
+  admin = callPackage ./admin.nix { };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2402ac3c720e..1fae157c2455 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6855,6 +6855,8 @@ with pkgs;
   freshrss = callPackage ../servers/web-apps/freshrss { };
   freshrss-extensions = recurseIntoAttrs (callPackage ../servers/web-apps/freshrss/extensions { });
 
+  fluxer-server = callPackage ../servers/web-apps/fluxer { };
+
   grafanaPlugins = recurseIntoAttrs (callPackages ../servers/monitoring/grafana/plugins { });
 
   inherit (callPackage ../servers/hbase { })
