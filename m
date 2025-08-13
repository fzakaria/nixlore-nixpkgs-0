From: "bdim" <i@bdim.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cloudflare-ddns: init at 2.0
Date: Wed, 13 Aug 2025 11:48:07 +0000
Message-ID: <433367.patch.5b42f3cb95bb@nixpkgs.nixlore.dev>
In-Reply-To: <433367@nixpkgs.nixlore.dev>
References: <433367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433367/commits/5b42f3cb95bb40f25f69827a64acdb1837d36d2b
X-GitHub-Login: bdim404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
---
 pkgs/by-name/cl/cloudflare-ddns/package.nix | 70 +++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/cl/cloudflare-ddns/package.nix

diff --git a/pkgs/by-name/cl/cloudflare-ddns/package.nix b/pkgs/by-name/cl/cloudflare-ddns/package.nix
new file mode 100644
index 000000000000..561fc0890f3e
--- /dev/null
+++ b/pkgs/by-name/cl/cloudflare-ddns/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  bashNonInteractive,
+  curl,
+  jq,
+  coreutils,
+  gawk,
+  gnugrep,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "cloudflare-ddns";
+  version = "2.0";
+
+  src = fetchFromGitHub {
+    owner = "fernvenue";
+    repo = finalAttrs.pname;
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+0AQAa7j6nPaIy0gHEKM1WgPJ7661+NBB1j/dsb7X9Q=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postPatch = ''
+    substituteInPlace cloudflare-ddns.sh \
+      --replace-fail '#!/bin/bash' '#!${lib.getExe bashNonInteractive}'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D cloudflare-ddns.sh $out/bin/cloudflare-ddns
+
+    wrapProgram $out/bin/cloudflare-ddns \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          curl
+          jq
+          coreutils
+          gawk
+          gnugrep
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lightweight Cloudflare DDNS script";
+    longDescription = ''
+      A lightweight script for updating Cloudflare DNS records automatically.
+      Supports IPv4 and IPv6, multiple records, smart monitoring, automatic caching,
+      multiple authentication methods, proxy support, systemd integration,
+      Telegram notifications, CSV logging, and hook commands.
+    '';
+    homepage = "https://github.com/fernvenue/cloudflare-ddns";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ bdim404 ];
+    platforms = lib.platforms.unix;
+    mainProgram = "cloudflare-ddns";
+  };
+})
