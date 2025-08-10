From: "Christian Harke" <christian@harke.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protopedal: init at 2.5
Date: Sun, 10 Aug 2025 16:07:21 +0000
Message-ID: <432559.patch.c70771cc5fa6@nixpkgs.nixlore.dev>
In-Reply-To: <432559@nixpkgs.nixlore.dev>
References: <432559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432559/commits/c70771cc5fa661f5a22335825df6168168155cc2
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protopedal/package.nix | 53 ++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/pr/protopedal/package.nix

diff --git a/pkgs/by-name/pr/protopedal/package.nix b/pkgs/by-name/pr/protopedal/package.nix
new file mode 100644
index 000000000000..2b1d190b8af3
--- /dev/null
+++ b/pkgs/by-name/pr/protopedal/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  runCommand,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "protopedal";
+  version = "2.5";
+
+  src = fetchFromGitLab {
+    owner = "openirseny";
+    repo = "protopedal";
+    tag = "release-${finalAttrs.version}";
+    hash = "sha256-3I7tpvqEE6IcWkKlRyCTF6J3+okyHwjC9ddylcU6PlE=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -D protopedal -t $out/bin/
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.help = runCommand {
+      name = "${finalAttrs.finalPackage}-help-test";
+      nativeBuildInputs = [ finalAttrs.finalPackage ];
+      script = ''
+        protopedal --help
+        touch $out
+      '';
+    };
+  };
+
+  meta = {
+    description = "Compatibility tool for sim racing pedals and force feedback steering wheels";
+    longDescription = ''
+      Helps with wheel and pedal detection by creating virtual devices
+      with extended capabilities. Facilitates merging devices, range
+      adjustments, custom curves, button to axis and axis to button
+      mappings.
+    '';
+    license = lib.licenses.eupl12;
+    homepage = "https://gitlab.com/openirseny/protopedal";
+    platforms = lib.platforms.all;
+    badPlatforms = lib.platforms.darwin;
+    maintainers = [ lib.maintainers.rake5k ];
+    mainProgram = "protopedal";
+  };
+})
