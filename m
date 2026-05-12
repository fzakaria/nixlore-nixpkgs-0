From: "nescias" <nescias@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sequoia-keystore-server: init at 0.2.0
Date: Tue, 12 May 2026 06:18:32 +0000
Message-ID: <519268.patch.cbe5976194a2@nixpkgs.nixlore.dev>
In-Reply-To: <519268@nixpkgs.nixlore.dev>
References: <519268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519268/commits/cbe5976194a2dba2a887a6d4629562505f657279
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../se/sequoia-keystore-server/package.nix    | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/se/sequoia-keystore-server/package.nix

diff --git a/pkgs/by-name/se/sequoia-keystore-server/package.nix b/pkgs/by-name/se/sequoia-keystore-server/package.nix
new file mode 100644
index 000000000000..2218a01c40da
--- /dev/null
+++ b/pkgs/by-name/se/sequoia-keystore-server/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  nettle,
+  pkg-config,
+  capnproto,
+}:
+rustPlatform.buildRustPackage (final: {
+  pname = "sequoia-keystore-server";
+  version = "0.2.0";
+
+  src = fetchFromGitLab {
+    owner = "sequoia-pgp";
+    repo = "sequoia-keystore";
+    rev = "server/v${final.version}";
+    hash = "sha256-UqlrMh1dDnykr69kR+fikx+mk9WsF9Y8jsfazKCvXV4=";
+  };
+
+  cargoHash = "sha256-uTpJzYncRQBs/mXiJylqmNw0/j4ia1MM4hhZ20g9Muw=";
+
+  buildAndTestSubdir = "server";
+
+  buildInputs = [ nettle.dev ];
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+    capnproto
+  ];
+
+  postInstall = ''
+    install -Dt $out/lib/sequoia $out/bin/${final.meta.mainProgram}
+    rm -rf $out/bin
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://gitlab.com/sequoia-pgp/sequoia-keystore";
+    license = lib.licenses.lgpl2Plus;
+    mainProgram = "sequoia-keystore";
+  };
+})
