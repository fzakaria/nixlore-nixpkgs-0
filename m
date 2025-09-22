From: "Jack Leightcap" <jack@leightcap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcagent: init at 0.1.0
Date: Mon, 22 Sep 2025 00:42:40 +0000
Message-ID: <445102.patch.cbd996f1f620@nixpkgs.nixlore.dev>
In-Reply-To: <445102@nixpkgs.nixlore.dev>
References: <445102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445102/commits/cbd996f1f620781445b585821a2ef1e0253c5fc9
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jason Odoom <jasonodoom@gmail.com>
---
 pkgs/by-name/lc/lcagent/package.nix | 51 +++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/lc/lcagent/package.nix

diff --git a/pkgs/by-name/lc/lcagent/package.nix b/pkgs/by-name/lc/lcagent/package.nix
new file mode 100644
index 000000000000..47e2b02d263f
--- /dev/null
+++ b/pkgs/by-name/lc/lcagent/package.nix
@@ -0,0 +1,51 @@
+{
+  fetchFromGitea,
+  lib,
+  stdenv,
+  flex,
+  bison,
+  librecast,
+  libsodium,
+  lcrq,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lcagent";
+  version = "0.1.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "librecast";
+    repo = "lcagent";
+    tag = finalAttrs.version;
+    hash = "sha256-Kr3VQ56V+Neo4CrKX5AasuftXNNJCx4NnsPz1UBBCog=";
+  };
+
+  nativeBuildInputs = [
+    bison
+    flex
+  ];
+
+  buildInputs = [
+    lcrq
+    librecast
+    libsodium
+  ];
+  installFlags = [ "PREFIX=$(out)" ];
+  doCheck = true;
+
+  meta = {
+    changelog = "https://codeberg.org/librecast/lcagent/src/tag/v${finalAttrs.version}/CHANGELOG.md";
+    description = "Librecast multicast agent";
+    homepage = "https://librecast.net/lcagent.html";
+    license = [
+      lib.licenses.gpl2Only
+      lib.licenses.gpl3Only
+    ];
+    mainProgram = "lcagent";
+    maintainers = with lib.maintainers; [
+      jleightcap
+      jasonodoom
+    ];
+    platforms = lib.platforms.gnu;
+  };
+})
