From: "Daniel Hill" <daniel@gluo.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pureref: force xcb mode for wayland
Date: Fri, 01 Aug 2025 02:46:07 +0000
Message-ID: <430013.patch.f8a5b255aff6@nixpkgs.nixlore.dev>
In-Reply-To: <430013@nixpkgs.nixlore.dev>
References: <430013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430013/commits/f8a5b255aff6e28af1f29feccfb45732a219cd6f
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pureref doesn't ship with a wayland backend and throws and error trying
to launch, this allows it to use XWayland in such situations.
---
 pkgs/by-name/pu/pureref/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pu/pureref/package.nix b/pkgs/by-name/pu/pureref/package.nix
index 069ff4f7e3a3..28f7cb01b497 100644
--- a/pkgs/by-name/pu/pureref/package.nix
+++ b/pkgs/by-name/pu/pureref/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   appimageTools,
+  makeWrapper,
   runCommand,
   curl,
   gnugrep,
@@ -32,11 +33,14 @@ appimageTools.wrapType1 {
   pname = "pureref";
   inherit version;
 
+  nativeBuildInputs = [ makeWrapper ];
+
   src = "${deb}/usr/bin/PureRef";
 
   extraInstallCommands = ''
     mv $out/bin/pureref $out/bin/PureRef
     cp -r ${deb}/usr/share $out
+    wrapProgram $out/bin/PureRef --set QT_QPA_PLATFORM xcb
   '';
 
   meta = with lib; {
