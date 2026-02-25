From: "Patrick Li" <baichuanli@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] charcoal: init at 0.3.2
Date: Wed, 25 Feb 2026 02:04:13 +0000
Message-ID: <493881.patch.0e30db5bb478@nixpkgs.nixlore.dev>
In-Reply-To: <493881@nixpkgs.nixlore.dev>
References: <493881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493881/commits/0e30db5bb478a17b9b16702c83e2bf6ff7761c17
X-GitHub-Login: Gorgeous-Patrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Command line dictionary using youdao dict API. Inspired by wudao-dict.

Homepage: https://github.com/LighghtEeloo/charcoal
---
 pkgs/by-name/ch/charcoal/package.nix | 60 ++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ch/charcoal/package.nix

diff --git a/pkgs/by-name/ch/charcoal/package.nix b/pkgs/by-name/ch/charcoal/package.nix
new file mode 100644
index 000000000000..7eb839611522
--- /dev/null
+++ b/pkgs/by-name/ch/charcoal/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  installShellFiles,
+  openssl,
+  alsa-lib,
+  didyoumean,
+  nix-update-script,
+  withAutocorrect ? true,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "charcoal";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "LighghtEeloo";
+    repo = "charcoal";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-cEwYyPS3KBZVzeZERI5jT1NR1xYnc/FZPZCi3gwyAeg=";
+  };
+
+  cargoHash = "sha256-ySFwL/y1mthVuie77vh9EjVLfVqIezjz0HoQ5CBG6nk=";
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ]
+  ++ lib.optionals withAutocorrect [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+  ];
+
+  postInstall = lib.optionalString withAutocorrect ''
+    wrapProgram $out/bin/charcoal \
+      --prefix PATH : ${lib.makeBinPath [ didyoumean ]}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command line dictionary using youdao dict API";
+    homepage = "https://github.com/LighghtEeloo/charcoal";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gorgeous-patrick ];
+    mainProgram = "charcoal";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
