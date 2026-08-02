From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msm-modem: init at 13
Date: Sun, 02 Aug 2026 14:00:31 +0000
Message-ID: <548419.patch.04a3452b9446@nixpkgs.nixlore.dev>
In-Reply-To: <548419@nixpkgs.nixlore.dev>
References: <548419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548419/commits/04a3452b944657d5e4ffe1fe3001b27924d580aa
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msm-modem/package.nix | 59 +++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ms/msm-modem/package.nix

diff --git a/pkgs/by-name/ms/msm-modem/package.nix b/pkgs/by-name/ms/msm-modem/package.nix
new file mode 100644
index 000000000000..1b7466e28c70
--- /dev/null
+++ b/pkgs/by-name/ms/msm-modem/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  nix-update-script,
+  makeWrapper,
+  gnugrep,
+  gawk,
+  libqmi,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "msm-modem";
+  version = "13";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.postmarketos.org";
+    owner = "postmarketOS";
+    repo = "msm-modem";
+    tag = finalAttrs.version;
+    hash = "sha256-kKDqYrd7yI3beS7kMVN+xqTBfNC4NTUgch2t/rDM9LE=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    makeWrapper
+  ];
+
+  mesonFlags = [
+    "-Ddownstream=false"
+    "-Dopenrc=false"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/libexec/msm-modem-uim-selection \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            libqmi
+            gawk
+            gnugrep
+          ]
+        }
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Common support for Qualcomm MSM modems";
+    homepage = "https://gitlab.postmarketos.org/postmarketOS/msm-modem";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    platforms = lib.platforms.linux;
+  };
+})
