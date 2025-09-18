From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytsurf: init at 3.1.8
Date: Thu, 18 Sep 2025 02:26:07 +0000
Message-ID: <443934.patch.d0a438b96ab8@nixpkgs.nixlore.dev>
In-Reply-To: <443934@nixpkgs.nixlore.dev>
References: <443934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443934/commits/d0a438b96ab89af85f625b0fcd10e459448d84a5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytsurf/package.nix | 82 ++++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/yt/ytsurf/package.nix

diff --git a/pkgs/by-name/yt/ytsurf/package.nix b/pkgs/by-name/yt/ytsurf/package.nix
new file mode 100644
index 000000000000..6c06ceca2f38
--- /dev/null
+++ b/pkgs/by-name/yt/ytsurf/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  bash,
+  coreutils,
+  findutils,
+  gawk,
+  gnugrep,
+  gnused,
+  yt-dlp,
+  mpv,
+  chafa,
+  curl,
+  jq,
+  fzf,
+  perl,
+  socat,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ytsurf";
+  version = "3.1.8";
+
+  src = fetchFromGitHub {
+    owner = "Stan-breaks";
+    repo = "ytsurf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mcDxWKg64ZQbdw9Mc53Zeh8/84gjckzH9o9yYqpbNkw=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  buildInputs = [ bash ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D ytsurf.sh $out/bin/ytsurf
+    wrapProgram $out/bin/ytsurf \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          bash
+          coreutils
+          findutils
+          gawk
+          gnugrep
+          gnused
+        ]
+      } \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          yt-dlp
+          mpv
+          chafa
+          curl
+          jq
+          fzf
+          perl
+          socat
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Search for YouTube videos from your terminal";
+    homepage = "https://github.com/Stan-breaks/ytsurf";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "ytsurf";
+    platforms = lib.platforms.unix;
+  };
+})
