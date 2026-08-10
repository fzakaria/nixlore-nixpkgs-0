From: "Tyler" <Tyler@nilsonintegrations.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feat: add proton-drive-cli
Date: Mon, 10 Aug 2026 01:35:02 +0000
Message-ID: <550968.patch.c81441aada8a@nixpkgs.nixlore.dev>
In-Reply-To: <550968@nixpkgs.nixlore.dev>
References: <550968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550968/commits/c81441aada8ad0805428684afcd77c40f310b74d
X-GitHub-Login: TylerNilson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-drive-cli/package.nix | 60 ++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/pr/proton-drive-cli/package.nix

diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
new file mode 100644
index 000000000000..a2b1c6f896ce
--- /dev/null
+++ b/pkgs/by-name/pr/proton-drive-cli/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  fetchurl,
+  buildFHSEnv,
+  pkgs,
+  stdenv,
+}:
+
+let
+  version = "0.7.0";
+  pname = "proton-drive";
+  system = "linux-x64";
+
+  protonSource = fetchurl {
+    url = "https://proton.me/download/drive/cli/${version}/${system}/${pname}";
+    hash = "sha256-Tjx0p6JdoA16DKnuIjqbewsjjaNXq2/P7gSlwxPd9NE=";
+  };
+
+  protonBinary = stdenv.mkDerivation {
+    name = "proton-drive-cli-binary";
+    src = protonSource;
+
+    dontUnpack = true;
+    dontStrip = true;
+    dontPatchELF = true;
+
+    installPhase = ''
+      mkdir -p $out/bin
+      cp $src $out/bin/proton-drive-cli
+      chmod +x $out/bin/proton-drive-cli
+    '';
+  };
+in
+buildFHSEnv {
+  name = "proton-drive-cli";
+
+  targetPkgs =
+    p: with p; [
+      stdenv.cc.cc.lib
+      zlib
+      libsecret
+      glib
+      dbus
+      pkg-config
+    ];
+
+  runScript = toString (
+    pkgs.writeScript "proton-drive-cli-wrapper" ''
+      exec ${protonBinary}/bin/proton-drive-cli "$@"
+    ''
+  );
+
+  meta = with lib; {
+    description = "Proton Drive Command Line Interface";
+    homepage = "https://proton.me/download/drive/cli";
+    license = licenses.unfree;
+    maintainers = "TylerNilson";
+    platforms = [ "x86_64-linux" ];
+  };
+}
