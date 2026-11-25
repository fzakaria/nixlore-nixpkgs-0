From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] watchyourlan: remove
Date: Wed, 25 Nov 2026 11:25:41 +0000
Message-ID: <592995.patch.a65c6142c8fb@nixpkgs.nixlore.dev>
In-Reply-To: <592995@nixpkgs.nixlore.dev>
References: <592995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592995/commits/a65c6142c8fb99536757b990351f52f73f4a725b
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has not been updated in more than a year and has a security issue CVE-2026-134850
https://github.com/NixOS/nixpkgs/issues/592907
---
 pkgs/by-name/wa/watchyourlan/package.nix | 44 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/wa/watchyourlan/package.nix

diff --git a/pkgs/by-name/wa/watchyourlan/package.nix b/pkgs/by-name/wa/watchyourlan/package.nix
deleted file mode 100644
index 667166d7be3a..000000000000
--- a/pkgs/by-name/wa/watchyourlan/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  buildGoModule,
-  fetchFromGitHub,
-  makeBinaryWrapper,
-  lib,
-  arp-scan,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "watchyourlan";
-  version = "2.1.4";
-
-  src = fetchFromGitHub {
-    owner = "aceberg";
-    repo = "WatchYourLAN";
-    tag = finalAttrs.version;
-    hash = "sha256-bSjigrnZH4dztx0Ho4w7Mmi20eVysWwYKGT1hsxSAZg=";
-  };
-
-  vendorHash = "sha256-ywNi0BIGU40kqWa2q3QqR/LCohdlmUThCrdVQhD1wGU=";
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  sourceRoot = "${finalAttrs.src.name}/backend";
-
-  nativeBuildInputs = [ makeBinaryWrapper ];
-
-  postFixup = ''
-    wrapProgram $out/bin/WatchYourLAN \
-      --prefix PATH : '${lib.makeBinPath [ arp-scan ]}'
-  '';
-
-  meta = {
-    description = "Lightweight network IP scanner with web GUI";
-    homepage = "https://github.com/aceberg/WatchYourLAN";
-    changelog = "https://github.com/aceberg/WatchYourLAN/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    mainProgram = "WatchYourLAN";
-    maintainers = [ lib.maintainers.iv-nn ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8ee5de367cec..effaafa43e89 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2924,6 +2924,7 @@ mapAliases {
   wasm-bindgen-cli = wasm-bindgen-cli_0_2_130;
   wasm-strip = throw "'wasm-strip' has been removed due to upstream deprecation. Use 'wabt' instead."; # Added 2025-11-06
   wasynth = throw "'wasynth' has been removed as it was discontinued upstream."; # Added 2026-09-04
+  watchyourlan = throw "'watchyourlan' has been removed as it is unmaintained upstream"; # Added 2026-11-25
   wavebox = throw "'wavebox' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-06-24
   wavelog = throw "'wavelog' has been removed due to lack of module, rendering the package useless"; # Added 2026-11-20
   waveterm = throw "'waveterm' has been removed due to EOL Electron and lack of maintainers in nixpkgs"; # Added 2026-09-17
