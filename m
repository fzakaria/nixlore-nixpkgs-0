From: "Mysaa Java" <mysaa@hadoly.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apacheHttpdPackages.mod_auth_openidc: init at 2.4.20.4
Date: Sat, 04 Jul 2026 21:43:33 +0000
Message-ID: <538500.patch.04a26da09864@nixpkgs.nixlore.dev>
In-Reply-To: <538500@nixpkgs.nixlore.dev>
References: <538500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538500/commits/04a26da098644689ee589f9819a4d2eb32a0203e
X-GitHub-Login: MysaaJava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mod_auth_openidc/default.nix              | 87 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/servers/http/apache-modules/mod_auth_openidc/default.nix

diff --git a/pkgs/servers/http/apache-modules/mod_auth_openidc/default.nix b/pkgs/servers/http/apache-modules/mod_auth_openidc/default.nix
new file mode 100644
index 000000000000..b7fd28a7788c
--- /dev/null
+++ b/pkgs/servers/http/apache-modules/mod_auth_openidc/default.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  autoreconfHook,
+  pkg-config,
+  apacheHttpd,
+  apr,
+  aprutil,
+  cjose,
+  curl,
+  jansson,
+  openssl,
+  pcre2,
+  zlib,
+  fetchFromGitHub,
+  nix-update-script,
+  removeReferencesTo,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+
+  pname = "mod_auth_openidc";
+  version = "2.4.20.4";
+
+  src = fetchFromGitHub {
+    owner = "OpenIDC";
+    repo = "mod_auth_openidc";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-9YBXozAcKj9XpBI67FQxIgeTpKVqsbtA7NFQW/9DdbY=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+  buildInputs = [
+    apacheHttpd
+    aprutil
+    cjose
+    curl
+    jansson
+    pcre2
+  ];
+
+  configureFlags = [
+    "--with-apxs=${apacheHttpd.dev}/bin/apxs"
+    "--without-hiredis"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 src/.libs/mod_auth_openidc.so $out/modules/mod_auth_openidc.so
+    runHook postInstall
+  '';
+
+  disallowedReferences =
+    map lib.getDev [
+      apacheHttpd
+      apr
+      aprutil
+      curl
+      openssl
+      jansson
+      pcre2
+      zlib
+      stdenv.cc.libc
+    ]
+    ++ [ stdenv.cc.cc ];
+
+  postFixup = ''
+    for target in ${lib.escapeShellArgs (map toString finalAttrs.disallowedReferences)}; do
+      ${lib.getExe removeReferencesTo} -t "$target" "$out/modules/mod_auth_openidc.so"
+    done
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/OpenIDC/mod_auth_openidc";
+    description = "OpenID authentication and authorization module for Apache";
+    changelog = "https://github.com/OpenIDC/mod_auth_openidc/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ mysaa ];
+  };
+
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0fcc237aa078..761f337b1e17 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6842,6 +6842,7 @@ with pkgs;
     {
       inherit apacheHttpd;
       mod_auth_mellon = callPackage ../servers/http/apache-modules/mod_auth_mellon { };
+      mod_auth_openidc = callPackage ../servers/http/apache-modules/mod_auth_openidc { };
       mod_ca = callPackage ../servers/http/apache-modules/mod_ca { };
       mod_crl = callPackage ../servers/http/apache-modules/mod_crl { };
       mod_cspnonce = callPackage ../servers/http/apache-modules/mod_cspnonce { };
