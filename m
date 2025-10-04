From: "b12f" <git@benjaminbaedorf.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] civicrm: init at 6.7.0
Date: Sat, 04 Oct 2025 20:33:15 +0000
Message-ID: <448618.patch.ad9ff77e931e@nixpkgs.nixlore.dev>
In-Reply-To: <448618@nixpkgs.nixlore.dev>
References: <448618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448618/commits/ad9ff77e931e8edddb89411d2ea7533df2a82d30
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/civicrm/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ci/civicrm/package.nix

diff --git a/pkgs/by-name/ci/civicrm/package.nix b/pkgs/by-name/ci/civicrm/package.nix
new file mode 100644
index 000000000000..edc6cc6c1d58
--- /dev/null
+++ b/pkgs/by-name/ci/civicrm/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+}:
+
+stdenv.mkDerivation rec {
+  name = "civicrm-standalone";
+  version = "6.7.0";
+  src = fetchzip {
+    url = "https://download.civicrm.org/civicrm-${version}-standalone.tar.gz";
+    hash = "sha256-/Kh4iqaC+Vt4DrAhe1Kidz2RBJixOn3uRhV4/SyMDU8=";
+  };
+  buildPhase = "";
+  installPhase = ''
+    mkdir -p $out
+    cp -ra * $out
+  '';
+
+  meta = {
+    homepage = "https://civicrm.org/";
+    changelog = "https://download.civicrm.org/release/${version}";
+    description = "Standalone version of CiviCRM, a CRM software for non-profit organizations.";
+    license = lib.licenses.agpl3Plus;
+    maintainers = [ lib.maintainers.b12f ];
+  };
+}
