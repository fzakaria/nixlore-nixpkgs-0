From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asahi-macsmc-battery: init at 20250713
Date: Tue, 05 Aug 2025 17:24:45 +0000
Message-ID: <431229.patch.41dc9f809bfb@nixpkgs.nixlore.dev>
In-Reply-To: <431229@nixpkgs.nixlore.dev>
References: <431229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431229/commits/41dc9f809bfbf8348b519b0567e46fa082c6b82d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../as/asahi-macsmc-battery/package.nix       | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/as/asahi-macsmc-battery/package.nix

diff --git a/pkgs/by-name/as/asahi-macsmc-battery/package.nix b/pkgs/by-name/as/asahi-macsmc-battery/package.nix
new file mode 100644
index 000000000000..8a9459356924
--- /dev/null
+++ b/pkgs/by-name/as/asahi-macsmc-battery/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  udevCheckHook,
+  bash,
+  coreutils,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "asahi-macsmc-battery";
+  version = "20250713";
+
+  src = fetchFromGitHub {
+    owner = "AsahiLinux";
+    repo = "asahi-scripts";
+    tag = "20250713";
+    hash = "sha256-4NqPaCrqr4R5xyI6aASEAQBtO996BqKCOAkxGoM0k4E=";
+  };
+
+  postPatch =
+    # Prevent the Makefile from running the "install" target as a
+    # prerequisite which leads to a build failure
+    ''
+      substituteInPlace Makefile \
+        --replace-fail "install-macsmc-battery: install" \
+                       "install-macsmc-battery:"
+    '';
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  dontBuild = true;
+
+  installTargets = "install-macsmc-battery";
+
+  nativeInstallCheckInputs = [ udevCheckHook ];
+  doInstallCheck = true;
+
+  fixupPhase = ''
+    runHook preFixup
+
+    substituteInPlace $out/lib/systemd/system/macsmc-battery-charge-control-end-threshold.service \
+       --replace-fail "ExecStart=sh" "ExecStart=${bash}/bin/sh" \
+       --replace-fail "cat" "${coreutils}/bin/cat"
+
+    runHook postFixup
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Control battery limits on Apple Silicon laptops";
+    longDescription = ''
+      To control the charging threshold: edit the value contained in
+      `/sys/class/power_supply/macsmc-battery/charge_control_end_threshold`
+      and the threshold should be automatically changed.
+    '';
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ normalcea ];
+    platforms = [ "aarch64-linux" ];
+  };
+})
