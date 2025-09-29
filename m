From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] leancrypto: init at 1.5.1
Date: Mon, 29 Sep 2025 16:19:58 +0000
Message-ID: <447221.patch.6982f2507353@nixpkgs.nixlore.dev>
In-Reply-To: <447221@nixpkgs.nixlore.dev>
References: <447221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447221/commits/6982f25073535b40ca6df8208bd41db19c1da9bf
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/le/leancrypto/package.nix | 53 ++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/le/leancrypto/package.nix

diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
new file mode 100644
index 000000000000..5f0c10e5b7c5
--- /dev/null
+++ b/pkgs/by-name/le/leancrypto/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "leancrypto";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "smuellerDD";
+    repo = "leancrypto";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-tTbjYljI2XRrmVdHyEn6knQV/HDPwBUR3O6OFc6RBPA=";
+  };
+
+  mesonFlags = [
+    (lib.mesonEnable "apps" false)
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  prePatch = ''
+    patchShebangs addon/*.sh apps/tests/*.sh
+  '';
+
+  # activate on version bump, then deactivate (long duration)
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Lean cryptographic library usable for bare-metal environments";
+    longDescription = ''
+      leancrypto offers a lean and versatile cryptographic library
+      building on Post Quantum Cryptography.
+    '';
+    homepage = "https://github.com/smuellerDD/leancrypto";
+    changelog = "https://github.com/smuellerDD/leancrypto/blob/master/CHANGES.md";
+    license = [
+      licenses.bsd3
+      licenses.gpl2
+    ];
+    maintainers = [ maintainers.thillux ];
+    platforms = platforms.all;
+  };
+})
