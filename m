From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Pavlov: init at 0.2.0
Date: Wed, 22 Jul 2026 12:55:43 +0000
Message-ID: <544544.patch.8c7d6800455a@nixpkgs.nixlore.dev>
In-Reply-To: <544544@nixpkgs.nixlore.dev>
References: <544544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544544/commits/8c7d6800455a67ea143ff2b9de5f7ceaf8231238
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/Pavlov/package.nix | 55 ++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/pa/Pavlov/package.nix

diff --git a/pkgs/by-name/pa/Pavlov/package.nix b/pkgs/by-name/pa/Pavlov/package.nix
new file mode 100644
index 000000000000..79348a915465
--- /dev/null
+++ b/pkgs/by-name/pa/Pavlov/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  arpa2cm,
+  arpa2common,
+  cmake,
+  libkrb5,
+  pkg-config,
+  python3,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "Pavlov";
+  version = "0.2.0";
+
+  src = fetchFromGitLab {
+    owner = "arpa2";
+    repo = "Pavlov";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xBvQCusKzl1+SsRO/L6l/x5jZYhcjjSkW3a/4B+ZVMY=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    arpa2common
+    cmake
+    libkrb5
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    arpa2cm
+    arpa2common
+    libkrb5
+  ];
+
+  prePatch = ''
+    patchShebangs test
+  '';
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Stimulus-response library and test program, based on a simple regular expression language";
+    homepage = "https://gitlab.com/arpa2/Pavlov";
+    # NO license yet? license = lib.licenses.bsd2;
+    teams = with lib.teams; [ ngi ];
+  };
+})
