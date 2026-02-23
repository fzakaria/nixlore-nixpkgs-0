From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pure-prompt-bash: init at 0-unstable-2020-10-02
Date: Mon, 23 Feb 2026 13:20:49 +0000
Message-ID: <493318.patch.42279ea0c4ac@nixpkgs.nixlore.dev>
In-Reply-To: <493318@nixpkgs.nixlore.dev>
References: <493318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493318/commits/42279ea0c4ac9ac3420003a75e14f57447f4a2a7
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pure-prompt-bash/package.nix | 33 ++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/pu/pure-prompt-bash/package.nix

diff --git a/pkgs/by-name/pu/pure-prompt-bash/package.nix b/pkgs/by-name/pu/pure-prompt-bash/package.nix
new file mode 100644
index 000000000000..0bf014bc7ac3
--- /dev/null
+++ b/pkgs/by-name/pu/pure-prompt-bash/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "pure-prompt-bash";
+  version = "0-unstable-2020-10-02";
+
+  src = fetchFromGitHub {
+    owner = "krashikiworks";
+    repo = "pure-prompt-bash";
+    rev = "110dfe79628bcdcdd585a586e6410cee4c702dc3";
+    sha256 = "sha256-lTpD4sZd56pSMafhNhC4+zyyeldoJ3k8qEmTTdJkK9Y=";
+  };
+
+  strictDeps = true;
+  installPhase = ''
+    mkdir -p $out/share
+    cp pure.bash $out/share/pure.bash
+  '';
+
+  meta = {
+    description = "Pure, the minimal prompt for bash";
+    homepage = "https://github.com/krashikiworks/pure-prompt-bash";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      matthewcroughan
+    ];
+  };
+}
