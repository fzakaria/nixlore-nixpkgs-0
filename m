From: "VisorCraft" <29009015+visorcraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mongrel: init at 5.71.41
Date: Thu, 13 Aug 2026 19:49:12 +0000
Message-ID: <552397.patch.7280cf9dcf96@nixpkgs.nixlore.dev>
In-Reply-To: <552397@nixpkgs.nixlore.dev>
References: <552397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552397/commits/7280cf9dcf96225bd0eb0ecc3ad637fe32705a5b
X-GitHub-Login: visorcraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  6 ++++
 pkgs/by-name/mo/mongrel/package.nix | 51 +++++++++++++++++++++++++++++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/mo/mongrel/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2eedf99c2311..fb1985955ea1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30153,6 +30153,12 @@
     githubId = 6148271;
     name = "Dave Nicponski";
   };
+  visorcraft = {
+    email = "packages@visorcraft.com";
+    github = "visorcraft";
+    githubId = 29009015;
+    name = "VisorCraft";
+  };
   vitorpavani = {
     email = "vipavani@hotmail.com";
     github = "vitorpavani";
diff --git a/pkgs/by-name/mo/mongrel/package.nix b/pkgs/by-name/mo/mongrel/package.nix
new file mode 100644
index 000000000000..5418457122af
--- /dev/null
+++ b/pkgs/by-name/mo/mongrel/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  webkitgtk_4_1,
+  libsoup_3,
+  glib-networking,
+}:
+
+let
+  pname = "mongrel";
+  version = "5.71.41";
+
+  src = fetchurl {
+    url = "https://downloads.visorcraft.com/mongrel/${version}/Mongrel_${version}_amd64.AppImage";
+    hash = "sha256-brOsELYwzD01yJ2rQnTsmPtvuIY6sGhB8AldCUGrigY=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraPkgs = pkgs: [
+    webkitgtk_4_1
+    libsoup_3
+    glib-networking
+  ];
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/mongrel.desktop -t $out/share/applications
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  meta = {
+    description = "Desktop workbench for databases, terminals, and API clients";
+    longDescription = ''
+      Mongrel is a multi-database desktop workbench covering 30+ database
+      engines, with SSH/Mosh/Telnet/Serial terminals, SFTP/SCP, Docker/Podman,
+      Kubernetes, and an HTTP/GraphQL/WebSocket/gRPC API client.
+    '';
+    homepage = "https://www.visorcraft.com/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ visorcraft ];
+    mainProgram = "mongrel";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
