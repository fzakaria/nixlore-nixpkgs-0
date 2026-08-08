From: "KristijanZic" <kristijan.zic@10x.engineering>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knockknock: init at 4.0.3
Date: Sat, 08 Aug 2026 16:34:28 +0000
Message-ID: <550531.patch.209b0489aa31@nixpkgs.nixlore.dev>
In-Reply-To: <550531@nixpkgs.nixlore.dev>
References: <550531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550531/commits/209b0489aa312d04d6851e2bcf46cdf994ac29d9
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knockknock/package.nix | 107 +++++++++++++++++++++++++
 1 file changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/kn/knockknock/package.nix

diff --git a/pkgs/by-name/kn/knockknock/package.nix b/pkgs/by-name/kn/knockknock/package.nix
new file mode 100644
index 000000000000..210a23dc4138
--- /dev/null
+++ b/pkgs/by-name/kn/knockknock/package.nix
@@ -0,0 +1,107 @@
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
+  pname = "knockknock";
+  version = "4.0.3";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchzip {
+    url = "https://github.com/objective-see/KnockKnock/releases/download/v${finalAttrs.version}/KnockKnock_${finalAttrs.version}.zip";
+    hash = "sha256-KHXnjHY11UYHEztcEGIhVf+G34IKLN5mftjVUxnsLbM=";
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
+    cp -R KnockKnock.app $out/Applications/
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin
+    makeWrapper $out/Applications/KnockKnock.app/Contents/MacOS/KnockKnock $out/bin/${finalAttrs.pname}
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+
+    tests = {
+      version = testers.runCommand {
+        name = "knockknock-version-test";
+        buildInputs = [ finalAttrs.finalPackage ];
+        script = ''
+          # Capture both stdout and stderr, and use `|| true` to suppress the 255 exit code
+          # which occurs because of the wrong version exit code imlementation in knockknock
+          # Fix when this is merged: https://github.com/objective-see/KnockKnock/pull/53
+          output=$(knockknock -version 2>&1 || true)
+
+          echo "$output" | grep -F "KnockKnock Version: ${finalAttrs.version}"
+
+          touch $out
+        '';
+      };
+
+      help = testers.runCommand {
+        name = "knockknock-help-test";
+        buildInputs = [ finalAttrs.finalPackage ];
+        script = ''
+          # Capture both stdout and stderr, and use `|| true` to suppress the 255 exit code
+          # which occurs because of the wrong help exit code imlementation in knockknock
+          # Fix when this is merged: https://github.com/objective-see/KnockKnock/pull/53
+          output=$(knockknock -h 2>&1 || true)
+
+          echo "$output" | grep -F "KNOCKNOCK USAGE:"
+
+          touch $out
+        '';
+      };
+    };
+  };
+
+  meta = {
+    mainProgram = "knockknock";
+    description = "Advanced utility that shows what is persistently installed on the computer";
+    longDescription = ''
+      "Who's there?", See what's persistently installed on your Mac!
+      Malware often installs itself persistently, to ensure it is automatically
+      (re)executed each time a computer is restarted. KnockKnock uncovers persistently
+      installed software in order to generically reveal such malware.
+    '';
+    homepage = "https://objective-see.org/products/knockknock.html";
+    downloadPage = "https://github.com/objective-see/KnockKnock/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/objective-see/KnockKnock/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    identifiers = {
+      cpeParts = {
+        vendor = "objective-see";
+        product = "knockknock";
+        version = finalAttrs.version;
+        target_sw = "macos";
+      };
+      purlParts = {
+        type = "github";
+        namespace = "objective-see";
+        name = "knockknock";
+        version = finalAttrs.version;
+      };
+    };
+    maintainers = with lib.maintainers; [ KristijanZic ];
+  };
+})
