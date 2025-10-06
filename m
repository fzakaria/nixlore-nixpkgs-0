From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] mkmtkhdr: init at 0-unstable-2022-11-10
Date: Mon, 06 Oct 2025 13:21:55 +0000
Message-ID: <449137.patch.3c5f4ba726a7@nixpkgs.nixlore.dev>
In-Reply-To: <449137@nixpkgs.nixlore.dev>
References: <449137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449137/commits/3c5f4ba726a73b8274fa176c8502478f5111fd9b
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/mk/mkmtkhdr/package.nix | 35 ++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/mk/mkmtkhdr/package.nix

diff --git a/pkgs/by-name/mk/mkmtkhdr/package.nix b/pkgs/by-name/mk/mkmtkhdr/package.nix
new file mode 100644
index 000000000000..cc1207dddcc2
--- /dev/null
+++ b/pkgs/by-name/mk/mkmtkhdr/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation {
+  pname = "mkmtkhdr";
+  version = "0-unstable-2022-11-10";
+
+  src = fetchFromGitHub {
+    owner = "osm0sis";
+    repo = "mkmtkhdr";
+    rev = "be292c5295feb8158603c8575850208ea6218a78";
+    hash = "sha256-eXC4OpjDCziahhhH73cOUkTsm1VFJE6wTtSk6RD5tqA=";
+  };
+
+  strictDeps = true;
+
+  # Unstream has an install target, but installs mkmtkhdr as `$out/bin`
+  # instead of `$out/bin/mkmtkhdr`
+  installPhase = ''
+    runHook preInstall
+    install -Dm555 mkmtkhdr -t $out/bin
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/osm0sis/mkmtkhdr";
+    description = "Tool to write MTK headers for split zImages and ramdisks";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    teams = [ lib.teams.android ];
+    mainProgram = "mkmtkhdr";
+  };
+}
