From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-sage: init at 1.3.0
Date: Thu, 15 Oct 2026 21:34:08 +0000
Message-ID: <574620.patch.a5bef0cac272@nixpkgs.nixlore.dev>
In-Reply-To: <574620@nixpkgs.nixlore.dev>
References: <574620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574620/commits/a5bef0cac272204aa5839d5aae1658404fe67c96
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-sage/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/zs/zsh-sage/package.nix

diff --git a/pkgs/by-name/zs/zsh-sage/package.nix b/pkgs/by-name/zs/zsh-sage/package.nix
new file mode 100644
index 000000000000..e82c6e76281d
--- /dev/null
+++ b/pkgs/by-name/zs/zsh-sage/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zsh-sage";
+  version = "1.3.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "UtsavMandal2022";
+    repo = "zsh-sage";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-mh3p7dUaR5iiy/xAf1zUFs1V12dBvLfV3xp4aB2TkYU=";
+  };
+
+  strictDeps = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/zsh-sage
+    cp -r * $out/share/zsh-sage/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Intelligent zsh autosuggestions with multi-signal ranking and confidence-colored ghost text";
+    homepage = "https://github.com/UtsavMandal2022/zsh-sage";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.mio ];
+  };
+})
