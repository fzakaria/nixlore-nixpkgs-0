From: "skilletfun" <skilletfun.laptew.sergey@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] opdshelf: init at 0-unstable-2026-11-21
Date: Sat, 05 Dec 2026 09:18:06 +0000
Message-ID: <597860.patch.619dc542df3a@nixpkgs.nixlore.dev>
In-Reply-To: <597860@nixpkgs.nixlore.dev>
References: <597860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597860/commits/619dc542df3aeef51929e9d24d70de3062b1c528
X-GitHub-Login: skilletfun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opdshelf/package.nix | 76 ++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/op/opdshelf/package.nix

diff --git a/pkgs/by-name/op/opdshelf/package.nix b/pkgs/by-name/op/opdshelf/package.nix
new file mode 100644
index 000000000000..f4bf7d6960ea
--- /dev/null
+++ b/pkgs/by-name/op/opdshelf/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  rustPlatform,
+  buildNpmPackage,
+  poppler-utils,
+  libarchive,
+  tzdata,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "opdshelf";
+  version = "0-unstable-2026-11-21";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "DanielPereod";
+    repo = "opdshelf";
+    rev = "3b9c292261a1be6bde4d2e964741376e286377aa";
+    hash = "sha256-0aRFqxRSl0iN+KguHqeq8LUJcLgGVq6ta9GUQSfj+Sw=";
+  };
+
+  cargoHash = "sha256-rLMOyaTw7KCr395RF2vWF/6/yBJhQr9SazQKgaBnV9s=";
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  opdshelf-front = buildNpmPackage {
+    pname = "opdshelf-front";
+    inherit (finalAttrs) version src;
+
+    npmDepsHash = "sha256-01HIwlKRN+rwFC4rqKcXSnZecWY9/DMtX/FAFP8AChM=";
+
+    installPhase = ''
+      runHook preInstall
+      cp -r static $out
+      runHook postInstall
+    '';
+  };
+
+  preBuild = ''
+    rm -rf static
+    cp -r ${finalAttrs.opdshelf-front} static
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/opdshelf \
+      --set TZDIR ${tzdata}/share/zoneinfo \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          poppler-utils
+          libarchive
+        ]
+      }
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=branch"
+      "--subpackage"
+      "opdshelf-front"
+    ];
+  };
+
+  meta = {
+    description = "Self-hosted OPDS server for an eBook library";
+    homepage = "https://github.com/DanielPereod/opdshelf";
+    license = lib.licenses.mit;
+    mainProgram = "opdshelf";
+    maintainers = with lib.maintainers; [ skilletfun ];
+    platforms = lib.platforms.all;
+  };
+})
