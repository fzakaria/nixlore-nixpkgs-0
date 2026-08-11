From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] 5greplay: rename to fivegreplay
Date: Tue, 11 Aug 2026 17:54:10 +0000
Message-ID: <551564.patch.52568e371615@nixpkgs.nixlore.dev>
In-Reply-To: <551564@nixpkgs.nixlore.dev>
References: <551564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551564/commits/52568e371615cc620f9cee7a3568a93fc791ca87
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/5g/5greplay/package.nix    | 49 -------------------------
 pkgs/by-name/fi/fivegreplay/package.nix | 49 +++++++++++++++++++++++++
 2 files changed, 49 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/by-name/5g/5greplay/package.nix
 create mode 100644 pkgs/by-name/fi/fivegreplay/package.nix

diff --git a/pkgs/by-name/5g/5greplay/package.nix b/pkgs/by-name/5g/5greplay/package.nix
deleted file mode 100644
index 7d54ca2e49a6..000000000000
--- a/pkgs/by-name/5g/5greplay/package.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gcc,
-  cmake,
-  git,
-  mmt-dpi,
-  libxml2,
-  libpcap,
-  libconfuse,
-  lksctp-tools,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "5greplay";
-  version = "1.0.0";
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "Montimage";
-    repo = "5Greplay";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-c3lETZHb4ppB28P8HD+w9yz67t5g8J1jToTu4Trgq94=";
-  };
-
-  nativeBuildInputs = [
-    gcc
-    cmake
-    git
-    mmt-dpi
-    libxml2
-    libpcap
-    libconfuse
-    lksctp-tools
-  ];
-
-  configurePhase = ''
-    make
-  '';
-
-  meta = {
-    description = "Tool for modifying and replaying 5G protocol network traffic using attack injection and fuzzing";
-    homepage = "https://github.com/Montimage/5Greplay";
-    changelog = "https://github.com/Montimage/5Greplay/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/fi/fivegreplay/package.nix b/pkgs/by-name/fi/fivegreplay/package.nix
new file mode 100644
index 000000000000..7d54ca2e49a6
--- /dev/null
+++ b/pkgs/by-name/fi/fivegreplay/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gcc,
+  cmake,
+  git,
+  mmt-dpi,
+  libxml2,
+  libpcap,
+  libconfuse,
+  lksctp-tools,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "5greplay";
+  version = "1.0.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Montimage";
+    repo = "5Greplay";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-c3lETZHb4ppB28P8HD+w9yz67t5g8J1jToTu4Trgq94=";
+  };
+
+  nativeBuildInputs = [
+    gcc
+    cmake
+    git
+    mmt-dpi
+    libxml2
+    libpcap
+    libconfuse
+    lksctp-tools
+  ];
+
+  configurePhase = ''
+    make
+  '';
+
+  meta = {
+    description = "Tool for modifying and replaying 5G protocol network traffic using attack injection and fuzzing";
+    homepage = "https://github.com/Montimage/5Greplay";
+    changelog = "https://github.com/Montimage/5Greplay/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
