From: "KristijanZic" <kristijan.zic@10x.engineering>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsmonitor: init at 1.3.0
Date: Sat, 08 Aug 2026 06:11:12 +0000
Message-ID: <550401.patch.564a9574687f@nixpkgs.nixlore.dev>
In-Reply-To: <550401@nixpkgs.nixlore.dev>
References: <550401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550401/commits/564a9574687f680d33e9d7c533248b3bc6c29956
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsmonitor/package.nix | 89 ++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/dn/dnsmonitor/package.nix

diff --git a/pkgs/by-name/dn/dnsmonitor/package.nix b/pkgs/by-name/dn/dnsmonitor/package.nix
new file mode 100644
index 000000000000..311ba2ca47f8
--- /dev/null
+++ b/pkgs/by-name/dn/dnsmonitor/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  makeWrapper,
+  nix-update-script,
+  testers,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "dnsmonitor";
+  version = "1.3.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchzip {
+    url = "https://github.com/objective-see/DNSMonitor/releases/download/v${finalAttrs.version}/DNSMonitor_${finalAttrs.version}.zip";
+    hash = "sha256-J77KwIbZXiQfrWCiReU9kKm09z4ivnqjDWL5Y9/KDV8=";
+
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -R DNSMonitor.app $out/Applications/
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin
+    makeWrapper $out/Applications/DNSMonitor.app/Contents/MacOS/DNSMonitor $out/bin/${finalAttrs.pname}
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+
+    tests = {
+      help = testers.runCommand {
+        name = "dnsmonitor-help-test";
+        buildInputs = [ finalAttrs.finalPackage ];
+        script = ''
+          # Capture both stdout and stderr, and use `|| true` to suppress the 255 exit code
+          # which occurs because of the wrong help exit code imlementation in dnsmonitor
+          # Fix when this is merged: https://github.com/objective-see/DNSMonitor/pull/12
+          output=$(dnsmonitor -h 2>&1 || true)
+
+          echo "$output" | grep -F "DNSMonitor (v${finalAttrs.version})"
+
+          touch $out
+        '';
+      };
+    };
+  };
+
+  meta = {
+    mainProgram = "dnsmonitor";
+    description = "Advanced utility that monitors DNS requests and responses on macOS";
+    longDescription = ''
+      Leveraging Apple Network Extension Framework, this utility monitors DNS requests and responses.
+    '';
+    homepage = "https://objective-see.org/products/utilities.html#DNSMonitor";
+    downloadPage = "https://objective-see.org/products/utilities.html#DNSMonitor";
+    changelog = "https://github.com/objective-see/DNSMonitor/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    identifiers = {
+      cpeParts = {
+        vendor = "objective-see";
+        product = "dnsmonitor";
+        version = finalAttrs.version;
+        target_sw = "macos";
+      };
+      purlParts = {
+        type = "github";
+        namespace = "objective-see";
+        name = "dnsmonitor";
+        version = finalAttrs.version;
+      };
+    };
+    maintainers = with lib.maintainers; [ KristijanZic ];
+  };
+})
