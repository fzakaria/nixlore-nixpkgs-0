From: "nebunebu" <nebu.nebuchadnezzar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reddix: init at 0.2.8
Date: Tue, 04 Nov 2025 01:58:37 +0000
Message-ID: <458316.patch.7f410bdd5070@nixpkgs.nixlore.dev>
In-Reply-To: <458316@nixpkgs.nixlore.dev>
References: <458316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458316/commits/7f410bdd5070a7e779ce54225f868f64f735f45d
X-GitHub-Login: nebunebu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reddix/package.nix | 48 ++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/re/reddix/package.nix

diff --git a/pkgs/by-name/re/reddix/package.nix b/pkgs/by-name/re/reddix/package.nix
new file mode 100644
index 000000000000..ad9706296546
--- /dev/null
+++ b/pkgs/by-name/re/reddix/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  sqlite,
+  stdenv,
+  darwin,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "reddix";
+  version = "0.2.8";
+
+  src = fetchFromGitHub {
+    owner = "ck-zhang";
+    repo = "reddix";
+    rev = "v${version}";
+    hash = "sha256-ZjsM2Q3vKKw47iOZQDBYTkG/CixErMmfniqZITZdhFY=";
+  };
+
+  cargoHash = "sha256-YRaV3UjgoW9Ursb1Nmh2z7WI7obc9Ow7z9Le6Gmwx9s=";
+
+  passthru.update-script = nix-update-script { };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    sqlite
+  ]
+  ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.AppKit
+    darwin.apple_sdk.frameworks.CoreServices
+    darwin.apple_sdk.frameworks.Security
+  ];
+
+  meta = {
+    description = "Reddix – Reddit, refined for the terminal";
+    homepage = "https://github.com/ck-zhang/reddix";
+    changelog = "https://github.com/ck-zhang/reddix/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nebunebu ];
+    mainProgram = "reddix";
+  };
+}
