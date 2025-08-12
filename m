From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] equihash: init at 1.0.10
Date: Tue, 12 Aug 2025 03:27:18 +0000
Message-ID: <432985.patch.3ed4d1426974@nixpkgs.nixlore.dev>
In-Reply-To: <432985@nixpkgs.nixlore.dev>
References: <432985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432985/commits/3ed4d1426974b7a2950e4df63f39aba510e6e4fa
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/eq/equihash/package.nix | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/eq/equihash/package.nix

diff --git a/pkgs/by-name/eq/equihash/package.nix b/pkgs/by-name/eq/equihash/package.nix
new file mode 100644
index 000000000000..f1cb8668978c
--- /dev/null
+++ b/pkgs/by-name/eq/equihash/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libsodium,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "equihash";
+  version = "1.0.10";
+
+  src = fetchFromGitHub {
+    owner = "stef";
+    repo = "equihash";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-s16MwWH/xYLl7MSayXLoQUtuTv4GsQgq+qbI14igcv8=";
+  };
+
+  strictDeps = true;
+
+  buildInputs = [ libsodium ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Memory-hard PoW with fast verification";
+    homepage = "https://github.com/stef/equihash/";
+    license = lib.licenses.cc0;
+    teams = [ lib.teams.ngi ];
+    # ld -z not available on darwin
+    platforms = lib.platforms.linux;
+  };
+})
