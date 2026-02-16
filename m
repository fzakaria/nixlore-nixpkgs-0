From: "Ananth Bhaskararaman" <antsub@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sprites-cli: init at 0.0.1-rc31
Date: Mon, 16 Feb 2026 07:03:04 +0000
Message-ID: <490951.patch.10112b58a7f4@nixpkgs.nixlore.dev>
In-Reply-To: <490951@nixpkgs.nixlore.dev>
References: <490951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490951/commits/10112b58a7f48b5edb428efcbce7a1a1931d4331
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sprites-cli/package.nix | 73 +++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/sp/sprites-cli/package.nix

diff --git a/pkgs/by-name/sp/sprites-cli/package.nix b/pkgs/by-name/sp/sprites-cli/package.nix
new file mode 100644
index 000000000000..9e850690f912
--- /dev/null
+++ b/pkgs/by-name/sp/sprites-cli/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+let
+  inherit (stdenvNoCC.hostPlatform) system;
+  throwSystem = throw "Unsupported system: ${system}";
+
+  platform =
+    {
+      x86_64-linux = {
+        os = "linux";
+        arch = "amd64";
+        sha256 = "sha256-tzM19cI1P83l1ioKRvTqE2ThXiP62JZzFbjBWVUqtQw=";
+      };
+      aarch64-linux = {
+        os = "linux";
+        arch = "arm64";
+        sha256 = "sha256-hRv0DfUsZQdCVOeXkbJ7tvnCypopeYD8z/+LkN+p0ic=";
+      };
+      x86_64-darwin = {
+        os = "darwin";
+        arch = "amd64";
+        sha256 = "sha256-UCNr5irx1x0xb+D9HjWgc46ESlq5Te8pbKsAcYujBYM=";
+      };
+      aarch64-darwin = {
+        os = "darwin";
+        arch = "arm64";
+        sha256 = "sha256-ULgnFMqG+wPEhMomeNhqwhokAcsIgFlvw4qA18CxyYc=";
+      };
+    }
+    .${system} or throwSystem;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "sprites-cli";
+  version = "0.0.1-rc31";
+
+  src = fetchurl {
+    url = "https://sprites-binaries.t3.storage.dev/client/v${finalAttrs.version}/sprite-${platform.os}-${platform.arch}.tar.gz";
+    sha256 = platform.sha256;
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    tar -xzf $src
+    found="$(find . -type f -name sprite -print -quit)"
+    if [ -z "$found" ]; then
+      echo "sprite binary not found after unpack" >&2
+      exit 1
+    fi
+    install -Dm755 "$found" $out/bin/sprite
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Command line interface for Fly.io Sprites";
+    homepage = "https://sprites.dev/";
+    license = licenses.unfreeRedistributable;
+    mainProgram = "sprite";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ ananthb ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+  };
+})
