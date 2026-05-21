From: "Darkone Linux" <darkone@darkone.yt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] calendars: init at 2.0.0
Date: Thu, 21 May 2026 18:32:42 +0000
Message-ID: <522751.patch.50223e6e0359@nixpkgs.nixlore.dev>
In-Reply-To: <522751@nixpkgs.nixlore.dev>
References: <522751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522751/commits/50223e6e0359207b3f136a14aba2b0f08b902cdd
X-GitHub-Login: darkone-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/calendars/default.nix       | 25 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/calendars/default.nix

diff --git a/pkgs/development/ocaml-modules/calendars/default.nix b/pkgs/development/ocaml-modules/calendars/default.nix
new file mode 100644
index 000000000000..350258297e8e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/calendars/default.nix
@@ -0,0 +1,25 @@
+{
+  buildDunePackage,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildDunePackage {
+  pname = "calendars";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "geneweb";
+    repo = "calendars";
+    rev = "v2.0.0";
+    hash = "sha256-bDTQr/uG3Yv1dNC10QpbBKPXAgT7p8TkUAx3dALKKpk=";
+  };
+
+  meta = with lib; {
+    description = "Calendar conversions handling Gregorian, Julian, French Republican and Hebrew";
+    homepage = "https://github.com/geneweb/calendars";
+    license = licenses.isc;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = [ lib.maintainers.darkone ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 9e4950454a7e..08141f0afdd9 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -178,6 +178,8 @@ let
 
         calendar = callPackage ../development/ocaml-modules/calendar { };
 
+        calendars = callPackage ../development/ocaml-modules/calendars { };
+
         callipyge = callPackage ../development/ocaml-modules/callipyge { };
 
         camlgpc = callPackage ../development/ocaml-modules/camlgpc { };
