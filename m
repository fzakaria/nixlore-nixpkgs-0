From: "Olivier 'reivilibre" <git.oo@emunest.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] emojicpp: init at 3.0.0
Date: Fri, 13 Feb 2026 01:14:05 +0000
Message-ID: <489975.patch.7dbf2c3f6f84@nixpkgs.nixlore.dev>
In-Reply-To: <489975@nixpkgs.nixlore.dev>
References: <489975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489975/commits/7dbf2c3f6f84f7ddab04f42e6f6e64b6b51938e3
X-GitHub-Login: reivilibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Olivier 'reivilibre <git.oo@emunest.net>
---
 pkgs/by-name/em/emojicpp/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/em/emojicpp/package.nix

diff --git a/pkgs/by-name/em/emojicpp/package.nix b/pkgs/by-name/em/emojicpp/package.nix
new file mode 100644
index 000000000000..a6ab58456747
--- /dev/null
+++ b/pkgs/by-name/em/emojicpp/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gperf,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "emojicpp";
+  version = "3.0.0";
+
+  src = fetchFromGitHub {
+    owner = "emmaexe";
+    repo = "emojicpp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2jFHRJvD/YQTFvjStGVm6ea/7+Tb3U9TF/JDlmFe0zY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    gperf
+  ];
+
+  meta = {
+    description = "A C++ library for parsing emoji names into emoji";
+    homepage = "https://github.com/emmaexe/emojicpp";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ reivilibre ];
+  };
+})
