From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binternet: init at 0-unstable-2026-09-28
Date: Mon, 11 May 2026 23:10:19 +0000
Message-ID: <519188.patch.b5b4ef4494ed@nixpkgs.nixlore.dev>
In-Reply-To: <519188@nixpkgs.nixlore.dev>
References: <519188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519188/commits/b5b4ef4494ed46d1638c42dbb0b80fc0e3e8de8d
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/bi/binternet/package.nix | 40 +++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/bi/binternet/package.nix

diff --git a/pkgs/by-name/bi/binternet/package.nix b/pkgs/by-name/bi/binternet/package.nix
new file mode 100644
index 000000000000..3a5be2aa1edb
--- /dev/null
+++ b/pkgs/by-name/bi/binternet/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "binternet";
+  version = "0-unstable-2026-09-28";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Ahwxorg";
+    repo = "Binternet";
+    rev = "9bb70ef26c8b79a315e77b79bfd346433d55cbb6";
+    hash = "sha256-QYf1iNqZhLGRNt5riMs6U8O7kjsAfL1FZDKj+9u2wPA=";
+  };
+
+  # PHP application, no build step
+  dontBuild = true;
+
+  postInstall = ''
+    mkdir -p $out/share/binternet
+    cp -r . $out/share/binternet/
+  '';
+
+  meta = {
+    description = "Custom Pinterest frontend";
+    longDescription = ''
+      Personalized alternative frontend for Pinterest written in PHP,
+      offering a different way to browse and view pins.
+    '';
+    homepage = "https://github.com/Ahwxorg/Binternet";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = lib.platforms.all;
+  };
+})
