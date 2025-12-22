From: "Kersten Kriegbaum" <kersten.kriegbaum@digitalfrontiers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eventsourcingdb: init at 1.2.0
Date: Mon, 22 Dec 2025 11:59:07 +0000
Message-ID: <473262.patch.f0a9b1032707@nixpkgs.nixlore.dev>
In-Reply-To: <473262@nixpkgs.nixlore.dev>
References: <473262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473262/commits/f0a9b1032707a436d8fc3a4a4aba79942cb54237
X-GitHub-Login: BadMomber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             |  6 +++
 pkgs/by-name/ev/eventsourcingdb/package.nix | 56 +++++++++++++++++++++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ev/eventsourcingdb/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f549bc555e41..1720d7adff2d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2866,6 +2866,12 @@
     githubId = 2806307;
     keys = [ { fingerprint = "00F4 21C4 C537 7BA3 9820 E13F 6B95 E13D E469 CC5D"; } ];
   };
+  badmomber = {
+    name = "Kersten Kriegbaum";
+    email = "kersten@badmomber.com";
+    github = "BadMomber";
+    githubId = 16656033;
+  };
   badmutex = {
     email = "github@badi.sh";
     github = "badmutex";
diff --git a/pkgs/by-name/ev/eventsourcingdb/package.nix b/pkgs/by-name/ev/eventsourcingdb/package.nix
new file mode 100644
index 000000000000..3a08664254b6
--- /dev/null
+++ b/pkgs/by-name/ev/eventsourcingdb/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+}:
+
+let
+  version = "1.2.0";
+  srcs = {
+    x86_64-linux = fetchurl {
+      url = "https://eventsourcingdb.s3.fr-par.scw.cloud/${version}/eventsourcingdb-linux-amd64";
+      hash = "sha256-FDr6mn1JiRG9jZNz+z+hAAyucM5AV1rmDuEZy5jZ82U=";
+    };
+
+    aarch64-linux = fetchurl {
+      url = "https://eventsourcingdb.s3.fr-par.scw.cloud/${version}/eventsourcingdb-linux-arm64";
+      hash = "sha256-/ObI789jqkP4wnPIfq7TuRO/1DZmQdmzfH9AL8XA2C4=";
+    };
+  };
+in
+stdenv.mkDerivation {
+  pname = "eventsourcingdb";
+  inherit version;
+  src =
+    srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  dontBuild = true;
+  dontConfigure = true;
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -m755 -D $src $out/bin/eventsourcingdb
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Database for event sourcing";
+    homepage = "https://eventsourcingdb.io/";
+    changelog = "https://docs.eventsourcingdb.io/about-eventsourcingdb/changelog";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    # https://docs.eventsourcingdb.io/about-eventsourcingdb/licensing/
+    license = lib.licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    maintainers = with lib.maintainers; [ badmomber ];
+    mainProgram = "eventsourcingdb";
+  };
+}
