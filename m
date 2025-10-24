From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odin4: init at 1.2.1-dc05e3ea
Date: Fri, 24 Oct 2025 17:41:09 +0000
Message-ID: <455311.patch.13c60223cdd4@nixpkgs.nixlore.dev>
In-Reply-To: <455311@nixpkgs.nixlore.dev>
References: <455311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455311/commits/13c60223cdd449dc3d4f3005ced8f6a89664c293
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/od/odin4/package.nix | 34 +++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/od/odin4/package.nix

diff --git a/pkgs/by-name/od/odin4/package.nix b/pkgs/by-name/od/odin4/package.nix
new file mode 100644
index 000000000000..107e423ffebe
--- /dev/null
+++ b/pkgs/by-name/od/odin4/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  autoPatchelfHook,
+}:
+stdenv.mkDerivation {
+  pname = "odin4";
+  version = "1.2.1-dc05e3ea";
+
+  src = fetchzip {
+    # https://xdaforums.com/t/official-samsung-odin-v4-1-2-1-dc05e3ea-for-linux.4453423/#post-86977569
+    url = "https://web.archive.org/web/20230225072710if_/https://forum.xda-developers.com/attachments/odin-zip.5629297/";
+    hash = "sha256-SoznK53UD/vblqeXBLRlkokaLJwhMZy7wqKufR0I8hI=";
+    extension = "zip";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm555 -t $out/bin odin4
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Firmware flasher for Samsung devices";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "odin4";
+  };
+}
