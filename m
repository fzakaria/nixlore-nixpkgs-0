From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbmonster: drop
Date: Mon, 28 Sep 2026 11:17:34 +0000
Message-ID: <567836.patch.faa3df1894a6@nixpkgs.nixlore.dev>
In-Reply-To: <567836@nixpkgs.nixlore.dev>
References: <567836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567836/commits/faa3df1894a6aefc9f267afc0fb386ddae9e7a5a
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbmonster/package.nix | 58 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 58 deletions(-)
 delete mode 100644 pkgs/by-name/db/dbmonster/package.nix

diff --git a/pkgs/by-name/db/dbmonster/package.nix b/pkgs/by-name/db/dbmonster/package.nix
deleted file mode 100644
index c0c213a9f05a..000000000000
--- a/pkgs/by-name/db/dbmonster/package.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  aircrack-ng,
-  fetchFromGitHub,
-  iproute2,
-  networkmanager,
-  python3,
-  tshark,
-  wirelesstools,
-}:
-
-python3.pkgs.buildPythonApplication {
-  pname = "dbmonster";
-  version = "0-unstable-2022-09-17";
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "90N45-d3v";
-    repo = "dBmonster";
-    rev = "4c79549079782a2991309120a55c8158701a9b70";
-    hash = "sha256-9RP3LmZF7P2c0+Jt/kMSVPb4cBtyH6P3FZ5UrQpBP0I=";
-  };
-
-  propagatedBuildInputs = [
-    aircrack-ng
-    iproute2
-    networkmanager
-    tshark
-    wirelesstools
-  ]
-  ++ (with python3.pkgs; [
-    matplotlib
-  ]);
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -vD dBmonster.py $out/bin/$pname.py
-
-    makeWrapper ${python3.interpreter} $out/bin/$pname \
-      --set PYTHONPATH "$PYTHONPATH:$out/bin/$pname" \
-      --add-flags "-O $out/bin/$pname.py"
-
-    runHook postInstall
-  '';
-
-  # Only script available
-  doCheck = false;
-
-  meta = {
-    description = "Tool to track WiFi devices by signal strength";
-    homepage = "https://github.com/90N45-d3v/dBmonster";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f5d1e3ca68b5..fbb7d34c27f6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -679,6 +679,7 @@ mapAliases {
   darkly-qt5 = throw "'darkly-qt' has been removed due to outdated KF5 dependencies"; # Added 2026-05-01
   daytona-bin = throw "'daytona-bin' has been removed, as it was unmaintained in nixpkgs"; # Added 2025-07-21
   dbench = throw "'dbench' has been removed as it is unmaintained for 14 years and broken"; # Added 2025-05-17
+  dbmonster = throw "'dbmonster' has been removed as it was unmaintained for 4 years"; # Added 2026-09-28
   dbus-sharp-1_0 = throw "'dbus-sharp-1_0' has been removed as it was unmaintained and had no dependents"; # Added 2025-08-25
   dbus-sharp-2_0 = throw "'dbus-sharp-2_0' has been removed as it was unmaintained and had no dependents"; # Added 2025-08-25
   dbus-sharp-glib-1_0 = throw "'dbus-sharp-glib-1_0' has been removed as it was unmaintained and had no dependents"; # Added 2025-08-25
