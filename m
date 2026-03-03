From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] worldmonitor: init at 2.5.23
Date: Tue, 03 Mar 2026 16:18:06 +0000
Message-ID: <496262.patch.b868ab63879d@nixpkgs.nixlore.dev>
In-Reply-To: <496262@nixpkgs.nixlore.dev>
References: <496262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496262/commits/b868ab63879d14e75b897237349425c5470a2371
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/worldmonitor/package.nix | 43 ++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/wo/worldmonitor/package.nix

diff --git a/pkgs/by-name/wo/worldmonitor/package.nix b/pkgs/by-name/wo/worldmonitor/package.nix
new file mode 100644
index 000000000000..f6918c1cdde4
--- /dev/null
+++ b/pkgs/by-name/wo/worldmonitor/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  appimageTools,
+}:
+
+let
+  version = "2.5.23";
+  pname = "worldmonitor";
+  cpu_name = stdenv.hostPlatform.parsed.cpu.name;
+  throwSystem = throw "Unsupported system: ${cpu_name}";
+
+  arch =
+    {
+      x86_64 = "amd64";
+    }
+    .${cpu_name} or cpu_name;
+
+  hash =
+    {
+      amd64 = "sha256-QEuPgOX1D0m08upP544NLCv5jXLnrHcCRT1TJIHKNY0=";
+      aarch64 = "sha256-ZISYarD8Kwgd9pulfbeId7gmL3YUDVtxAPlcecw19lQ=";
+    }
+    .${arch} or throwSystem;
+
+  src = fetchurl {
+    url = "https://github.com/koala73/worldmonitor/releases/download/v${version}/World.Monitor_${version}_${arch}.AppImage";
+    hash = hash;
+  };
+
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+  meta = {
+    description = "Real-time global intelligence dashboard";
+    mainProgram = "worldmonitor";
+    homepage = "https://github.com/koala73/worldmonitor";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ skohtv ];
+    platforms = lib.platforms.linux;
+  };
+}
