From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] citrix-workspace: ship the logging user service
Date: Fri, 18 Sep 2026 15:11:52 +0000
Message-ID: <564624.patch.53c42c584002@nixpkgs.nixlore.dev>
In-Reply-To: <564624@nixpkgs.nixlore.dev>
References: <564624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564624/commits/53c42c584002c2d491e2faea22374091d82a12d0
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retain the vendor ctxcwalogd user unit that the non-root installer
writes outside the package output. Document opt-in NixOS registration so
logging tools can connect to the daemon without introducing a system
service.
---
 doc/packages/citrix.section.md               | 10 ++++++++++
 pkgs/by-name/ci/citrix-workspace/package.nix |  8 ++++++++
 2 files changed, 18 insertions(+)

diff --git a/doc/packages/citrix.section.md b/doc/packages/citrix.section.md
index fe59f083a0b1..ff3589e3f1b8 100644
--- a/doc/packages/citrix.section.md
+++ b/doc/packages/citrix.section.md
@@ -6,6 +6,16 @@ The [Citrix Workspace App](https://www.citrix.com/products/workspace-app/) is a
 
 The tarball archive needs to be downloaded manually, as the license agreements of the vendor for [Citrix Workspace](https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux-latest.html) needs to be accepted first. Then run `nix-prefetch-url file://$PWD/linuxx64-$version.tar.gz`. With the archive available in the store, the package can be built and installed with Nix.
 
+The package includes the `ctxcwalogd.service` user unit required by Citrix's logging tools.
+To enable it on NixOS:
+
+```nix
+{
+  systemd.packages = [ pkgs.citrix-workspace ];
+  systemd.user.services.ctxcwalogd.wantedBy = [ "default.target" ];
+}
+```
+
 ## Citrix Self-service {#sec-citrix-selfservice}
 
 The [self-service](https://support.citrix.com/article/CTX200337) is an application for managing Citrix desktops and applications. Please note that this feature only works with at least `citrix_workspace_20_06_0` and later versions.
diff --git a/pkgs/by-name/ci/citrix-workspace/package.nix b/pkgs/by-name/ci/citrix-workspace/package.nix
index c374ac1264b7..b89568f99f2d 100644
--- a/pkgs/by-name/ci/citrix-workspace/package.nix
+++ b/pkgs/by-name/ci/citrix-workspace/package.nix
@@ -344,6 +344,14 @@ stdenv.mkDerivation (finalAttrs: {
       # the tarball still contains the legacy WebKitGTK 4.0 bundle.
       rm -rf "$ICAInstDir/Webkit2gtk4.0"
 
+      # hinst installs this user unit outside the package for non-root installs.
+      mkdir -p $out/lib/systemd/user
+      sed \
+        -e '/^#/d' \
+        -e "s,###ICAROOT###,$ICAInstDir,g" \
+        -e 's,###USER###,default,' \
+        linuxx64/linuxx64.cor/ctxcwalogd.service > $out/lib/systemd/user/ctxcwalogd.service
+
       # FHS launcher hinst generates even for non-root installs; it hardcodes
       # store paths without any of the wrapper environment.
       rm -f "$ICAInstDir/wfica.sh"
