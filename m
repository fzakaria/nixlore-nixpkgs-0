From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nam-shub-of-enki: init at 0-unstable-2026-08-16
Date: Sat, 17 Oct 2026 06:49:49 +0000
Message-ID: <575149.patch.e2154dab0d98@nixpkgs.nixlore.dev>
In-Reply-To: <575149@nixpkgs.nixlore.dev>
References: <575149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575149/commits/e2154dab0d9802a88608c067758902e6538eef27
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based-on-patch-by: Gergely Nagy <curl${IFS}174070135.xyz/c2c/d2a1c40a-e322-4b84-9472-1318abc3dcff@gergo.csillger.hu>
Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/na/nam-shub-of-enki/package.nix | 82 ++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/na/nam-shub-of-enki/package.nix

diff --git a/pkgs/by-name/na/nam-shub-of-enki/package.nix b/pkgs/by-name/na/nam-shub-of-enki/package.nix
new file mode 100644
index 000000000000..4d9c7f134852
--- /dev/null
+++ b/pkgs/by-name/na/nam-shub-of-enki/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitea,
+  emacs,
+  emacsPackagesFor,
+  iocaine,
+  just,
+  unstableGitUpdater,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "nam-shub-of-enki";
+  version = "0-unstable-2026-08-16";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitea {
+    domain = "git.madhouse-project.org";
+    owner = "iocaine";
+    repo = "nam-shub-of-enki";
+    rev = "951fd3d6f9700bc87639f82551d0c2c1e6b7e8b3";
+    hash = "sha256-cJkmtIsSz/pxNkqgjUUjfbUcxZ9OV2EIRKpukEC8sFc=";
+  };
+
+  nativeBuildInputs =
+    let
+      emacs' = (emacsPackagesFor emacs).emacsWithPackages (
+        epkgs:
+        (with epkgs; [
+          org-roam
+          ox-hugo
+          projectile
+        ])
+      );
+    in
+    [
+      just
+      emacs'
+    ];
+
+  nativeCheckInputs = [
+    iocaine
+  ];
+
+  doCheck = true;
+
+  buildPhase = "just build code";
+
+  checkPhase = "just build tests";
+
+  installPhase = ''
+    mkdir -p $out
+    cp -prd out/* $out/
+  '';
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    description = "Bot detection and classification module for Iocaine";
+    longDescription = ''
+      This package provides a `nam-shub-of-enki` request handler for use with `pkgs.iocaine`.
+
+      On NixOS, this module be used with the following configuration:
+      ```nix
+      {
+        services.iocaine.settings.handler.nam-shub-of-enki = {
+          path = pkgs.nam-shub-of-enki;
+          language = "roto";
+        };
+      }
+      ```
+
+      Additional configuration is needed for a working module. See the [upstream documentation](https://3.nam-shub-of-enki.iocaine.madhouse-project.org).
+    '';
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmasquadron ];
+    inherit (iocaine.meta) platforms;
+    homepage = "https://git.madhouse-project.org/iocaine/nam-shub-of-enki";
+  };
+}
