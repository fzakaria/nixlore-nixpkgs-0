From: "megapixel-code" <chainemegapixel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pascal-language-server: init at 13-08-2026
Date: Fri, 06 Nov 2026 18:17:45 +0000
Message-ID: <584114.patch.5f5682203a2b@nixpkgs.nixlore.dev>
In-Reply-To: <584114@nixpkgs.nixlore.dev>
References: <584114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584114/commits/5f5682203a2bef35173d543c8545d9df12c6eaa7
X-GitHub-Login: megapixel-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pa/pascal-language-server/package.nix     | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/pa/pascal-language-server/package.nix

diff --git a/pkgs/by-name/pa/pascal-language-server/package.nix b/pkgs/by-name/pa/pascal-language-server/package.nix
new file mode 100644
index 000000000000..d5a12582c5b7
--- /dev/null
+++ b/pkgs/by-name/pa/pascal-language-server/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fpc,
+  lazarus,
+  writableTmpDirAsHomeHook,
+  makeWrapper,
+  bash,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pascal-language-server";
+  version = "13-08-2026";
+
+  src = fetchFromGitHub {
+    owner = "genericptr";
+    repo = "pascal-language-server";
+    rev = "818f6330b721ed5c89d1fd8f66186f11b7b242b4";
+    hash = "sha256-2ZtT8tnD8to9swB4djXXsv/uIxzDq6y9xZ4+Hy0mV0s=";
+  };
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    fpc
+    lazarus
+    writableTmpDirAsHomeHook # lazarus tries to create files in $HOME/.lazarus
+    makeWrapper
+    bash
+  ];
+
+  buildPhase = ''
+    lazbuild --lazarusdir="${lazarus}/share/lazarus" \
+      src/protocol/lspprotocol.lpk \
+      src/serverprotocol/lspserver.lpk \
+      src/standard/pasls.lpi
+  '';
+
+  installPhase = ''
+    mkdir -p "$out/bin"
+    mkdir -p "$out/opt"
+
+    cp "src/standard/pasls" "$out/opt/pasls"
+    makeWrapper "$out/opt/pasls" "$out/bin/pasls" \
+      --prefix FPCDIR : ${lazarus}/share/fpcsrc \
+      --prefix PP : ${fpc}/bin/fpc \
+      --prefix LAZARUSDIR : ${lazarus}/share/lazarus
+  '';
+
+  meta = {
+    description = "An LSP server implementation for Pascal variants that are supported by Free Pascal, including Object Pascal.";
+    homepage = "https://github.com/genericptr/pascal-language-server";
+    license = with lib.licenses; [ gpl3 ];
+    maintainers = with lib.maintainers; [ megapixel-code ];
+    mainProgram = "pasls";
+    platforms = lib.platforms.unix;
+  };
+})
