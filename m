From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapper: init at 1.1
Date: Mon, 13 Apr 2026 10:38:49 +0000
Message-ID: <509514.patch.1cfa00c982ba@nixpkgs.nixlore.dev>
In-Reply-To: <509514@nixpkgs.nixlore.dev>
References: <509514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509514/commits/1cfa00c982bad0c79f76c11286740d76fe3215aa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zaps arguments and environment from the process list

https://github.com/hackerschoice/zapper
---
 pkgs/by-name/za/zapper/package.nix | 45 ++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/za/zapper/package.nix

diff --git a/pkgs/by-name/za/zapper/package.nix b/pkgs/by-name/za/zapper/package.nix
new file mode 100644
index 000000000000..fe22cfa0cae6
--- /dev/null
+++ b/pkgs/by-name/za/zapper/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  glibc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zapper";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "hackerschoice";
+    repo = "zapper";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k8tkM3/hRSWwsgLiv9+n06INYpk6tz0hMZtOcOlQfLw=";
+  };
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  buildInputs = [ glibc.static ];
+
+  buildFlags = [ "zapper" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 zapper $out/bin/zapper
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Zaps arguments and environment from the process list";
+    homepage = "https://github.com/hackerschoice/zapper";
+    changelog = "https://github.com/hackerschoice/zapper/releases/tag/v${finalAttrs.src.tag}";
+    # https://github.com/hackerschoice/zapper/issues/4
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "zapper";
+    platforms = lib.platforms.all;
+  };
+})
