From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multimidicast: init at 1.4
Date: Sun, 10 Aug 2025 15:53:37 +0000
Message-ID: <432556.patch.f440d9988c05@nixpkgs.nixlore.dev>
In-Reply-To: <432556@nixpkgs.nixlore.dev>
References: <432556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432556/commits/f440d9988c05c135426a6d8b60ebf8e79d304244
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multimidicast/package.nix | 36 +++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/mu/multimidicast/package.nix

diff --git a/pkgs/by-name/mu/multimidicast/package.nix b/pkgs/by-name/mu/multimidicast/package.nix
new file mode 100644
index 000000000000..f4f04e65b636
--- /dev/null
+++ b/pkgs/by-name/mu/multimidicast/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  alsa-lib,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  name = "multimidicast";
+  version = "1.4";
+
+  src = fetchzip {
+    url = "https://llg.cubic.org/tools/multimidicast/multimidicast-${finalAttrs.version}.tar.gz";
+    hash = "sha256-fuZKl9C5kr4bodVz+QsYbSTmWmsWNTiFU2eeYR9hw6Y=";
+  };
+
+  strictDeps = true;
+
+  buildInputs = [ alsa-lib ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm 755 multimidicast -t $out/bin
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Sends and receives MIDI from Alsa sequencers over your network";
+    homepage = "https://llg.cubic.org/tools/multimidicast";
+    license = lib.licenses.free;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ mrtnvgr ];
+  };
+})
