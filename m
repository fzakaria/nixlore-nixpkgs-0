From: "Adam J. Butler" <85082674+adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] Create package.nix
Date: Thu, 24 Jul 2025 04:00:32 +0000
Message-ID: <427952.patch.12cf5bfbb93b@nixpkgs.nixlore.dev>
In-Reply-To: <427952@nixpkgs.nixlore.dev>
References: <427952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427952/commits/12cf5bfbb93b58853e513ed7e4ae52ad18d59225
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First draft with no testing
---
 .../au/automatic-ripping-machine/package.nix  | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/au/automatic-ripping-machine/package.nix

diff --git a/pkgs/by-name/au/automatic-ripping-machine/package.nix b/pkgs/by-name/au/automatic-ripping-machine/package.nix
new file mode 100644
index 000000000000..e02eff44bc15
--- /dev/null
+++ b/pkgs/by-name/au/automatic-ripping-machine/package.nix
@@ -0,0 +1,44 @@
+{ lib, stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname   = "automatic-ripping-machine";
+  version = "2.17.4";
+
+  src = fetchFromGitHub {
+    owner  = "automatic-ripping-machine";
+    repo   = "automatic-ripping-machine";
+    tag    = "${finalAttrs.version}";
+    sha256 = "sha256-1EoRiNQUvV/PdI77n+vkE0tSHUP6NtidpCcfdwI2tCc=";
+  };
+
+  # No compilation needed; just copy the source files
+  buildPhase = "true";
+
+  installPhase = ''
+    # Copy all files to /opt/arm in the output
+    mkdir -p "$out/opt/arm"
+    cp -r --no-preserve=ownership . "$out/opt/arm"
+
+    # Install default configuration files
+    install -D -m644 setup/arm.yaml       "$out/opt/arm/setup/arm.yaml"
+    install -D -m644 setup/apprise.yaml   "$out/opt/arm/setup/apprise.yaml"
+    install -D -m644 setup/.abcde.conf    "$out/opt/arm/setup/.abcde.conf"
+    # Udev rule and systemd unit (for reference in NixOS module)
+    install -D -m644 setup/51-automedia.rules "$out/lib/udev/rules.d/51-automedia.rules"
+    install -D -m644 setup/armui.service     "$out/lib/systemd/system/armui.service"
+    # License
+    install -D -m644 LICENSE "$out/share/licenses/${finalAttrs.pname}/LICENSE"
+  '';
+
+  # ARM is a set of Python scripts, so ensure Python is available at runtime
+  # (Dependencies will be provided via NixOS module using python with packages)
+  buildInputs = [ ];
+
+  meta = {
+    description = "Automatic Ripping Machine – scripts for ripping and encoding optical discs";
+    homepage    = "https://github.com/automatic-ripping-machine/automatic-ripping-machine";
+    license     = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];  # (Add yourself or appropriate maintainer here)
+    platforms   = lib.platforms.linux;
+  };
+})
