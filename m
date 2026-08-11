From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] 5greplay: init at 1.0.0
Date: Tue, 11 Aug 2026 17:54:09 +0000
Message-ID: <551564.patch.ca5884efb378@nixpkgs.nixlore.dev>
In-Reply-To: <551564@nixpkgs.nixlore.dev>
References: <551564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551564/commits/ca5884efb3785a946fc024ff2346024fdf819134
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/5g/5greplay/package.nix | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/5g/5greplay/package.nix

diff --git a/pkgs/by-name/5g/5greplay/package.nix b/pkgs/by-name/5g/5greplay/package.nix
new file mode 100644
index 000000000000..7d54ca2e49a6
--- /dev/null
+++ b/pkgs/by-name/5g/5greplay/package.nix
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
