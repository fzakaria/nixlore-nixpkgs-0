From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tracker: init at 0.1.15
Date: Wed, 03 Dec 2025 22:03:12 +0000
Message-ID: <467625.patch.7531442da143@nixpkgs.nixlore.dev>
In-Reply-To: <467625@nixpkgs.nixlore.dev>
References: <467625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467625/commits/7531442da1437834eef4087734053dcf1170fac5
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracker/package.nix | 37 +++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix          |  1 -
 2 files changed, 37 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/tr/tracker/package.nix

diff --git a/pkgs/by-name/tr/tracker/package.nix b/pkgs/by-name/tr/tracker/package.nix
new file mode 100644
index 000000000000..f69fccc390ed
--- /dev/null
+++ b/pkgs/by-name/tr/tracker/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "tracker";
+  version = "0.1.15";
+
+  src = fetchFromGitHub {
+    owner = "ShenMian";
+    repo = "tracker";
+    rev = "v${version}";
+    hash = "sha256-wYiimdi0l8X+CZHPY2geILpg3RTBy8LNQwU0J+cVabQ=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  cargoHash = "sha256-iSbs/q2xi9+tw3twuJpZ8Xky2N4ss5bqMSq1Dx0eCT8=";
+
+  meta = {
+    description = "A terminal-based real-time satellite tracking and orbit prediction application";
+    homepage = "https://github.com/ShenMian/tracker";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    mainProgram = "tracker";
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c6db26d29989..e2745e52fea0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1580,7 +1580,6 @@ mapAliases {
   tomcat_connectors = throw "'tomcat_connectors' has been renamed to/replaced by 'apacheHttpdPackages.mod_jk'"; # Converted to throw 2025-10-27
   tooling-language-server = deputy; # Added 2025-06-22
   tor-browser-bundle-bin = throw "'tor-browser-bundle-bin' has been renamed to/replaced by 'tor-browser'"; # Converted to throw 2025-10-27
-  tracker = throw "'tracker' has been renamed to/replaced by 'tinysparql'"; # Converted to throw 2025-10-27
   tracker-miners = throw "'tracker-miners' has been renamed to/replaced by 'localsearch'"; # Converted to throw 2025-10-27
   transfig = throw "'transfig' has been renamed to/replaced by 'fig2dev'"; # Converted to throw 2025-10-27
   transifex-client = throw "'transifex-client' has been renamed to/replaced by 'transifex-cli'"; # Converted to throw 2025-10-27
