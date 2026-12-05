From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] oqs-provider: drop
Date: Sat, 05 Dec 2026 22:49:41 +0000
Message-ID: <598125.patch.da911c8dd0e3@nixpkgs.nixlore.dev>
In-Reply-To: <598125@nixpkgs.nixlore.dev>
References: <598125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598125/commits/da911c8dd0e3a784dd7d88b33c525b547de3ed3a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oq/oqs-provider/package.nix | 60 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 60 deletions(-)
 delete mode 100644 pkgs/by-name/oq/oqs-provider/package.nix

diff --git a/pkgs/by-name/oq/oqs-provider/package.nix b/pkgs/by-name/oq/oqs-provider/package.nix
deleted file mode 100644
index c6d8a7bfad8f..000000000000
--- a/pkgs/by-name/oq/oqs-provider/package.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  openssl,
-  liboqs,
-  lib,
-  nix-update-script,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "oqs-provider";
-  version = "0.11.0";
-
-  src = fetchFromGitHub {
-    owner = "open-quantum-safe";
-    repo = "oqs-provider";
-    tag = finalAttrs.version;
-    hash = "sha256-7nPYnlq6/GokWceHk1ZcnZo9A1z6LMtLBGM61zHvcyY=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    openssl
-    liboqs
-  ];
-
-  nativeCheckInputs = [ openssl.bin ];
-
-  configureFlags = [ "--with-modulesdir=$$out/lib/ossl-modules" ];
-
-  postPatch = ''
-    echo ${finalAttrs.version} > VERSION
-  '';
-
-  preInstall = ''
-    mkdir -p "$out"
-    for dir in "$out" "${openssl.out}"; do
-      mkdir -p .install/"$(dirname -- "$dir")"
-      ln -s "$out" ".install/$dir"
-    done
-    export DESTDIR="$(realpath .install)"
-  '';
-
-  enableParallelInstalling = false;
-
-  doCheck = true;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    homepage = "https://github.com/open-quantum-safe/oqs-provider";
-    description = "Open Quantum Safe provider for OpenSSL (3.x)";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ rixxc ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0efbad8a4f29..680e07af7aad 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2157,6 +2157,7 @@ mapAliases {
   openzwave = throw "openzwave was removed because upstream is no longer maintained. Consider using zwave-js-server"; # Added 2026-05-14
   opera = throw "'opera' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-05-19
   opusTools = warnAlias "'opusTools' has been renamed to 'opus-tools'" opus-tools; # Added 2026-02-12
+  oqs-provider = throw "'oqs-provider' has been removed together with 'openssl_oqs', as mainline OpenSSL 3.5.0+ ships with PQC primitives"; # Added 2026-12-05
   orion = throw "'orion' was removed because it depended on the deprecated GTK2 engine."; # Added 2026-07-22
   orogene = throw "'orogene' uses a wasm-specific fork of async-tar that is vulnerable to CVE-2025-62518, which is not supported by its upstream"; # Added 2025-10-24
   ortp = throw "'ortp' has been moved to 'linphonePackages.ortp'"; # Added 2025-09-20
