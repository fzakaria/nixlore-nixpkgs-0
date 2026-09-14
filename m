From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntpsec: init at 1.2.5
Date: Mon, 14 Sep 2026 15:18:16 +0000
Message-ID: <563253.patch.a872dc50200d@nixpkgs.nixlore.dev>
In-Reply-To: <563253@nixpkgs.nixlore.dev>
References: <563253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563253/commits/a872dc50200d9665b1d24ad8d33587abe15efaac
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntpsec/package.nix | 125 +++++++++++++++++++++++++++++
 1 file changed, 125 insertions(+)
 create mode 100644 pkgs/by-name/nt/ntpsec/package.nix

diff --git a/pkgs/by-name/nt/ntpsec/package.nix b/pkgs/by-name/nt/ntpsec/package.nix
new file mode 100644
index 000000000000..cbe4e2900c13
--- /dev/null
+++ b/pkgs/by-name/nt/ntpsec/package.nix
@@ -0,0 +1,125 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  asciidoctor,
+  bison,
+  directoryListingUpdater,
+  iana-etc,
+  libcap,
+  libseccomp,
+  openssl,
+  pkg-config,
+  pps-tools,
+  python3,
+  versionCheckHook,
+  wafHook,
+  withDocs ? true,
+  withSeccomp ? stdenv.hostPlatform.isLinux,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ntpsec";
+  version = "1.2.5";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://ftp.ntpsec.org/pub/releases/ntpsec-${finalAttrs.version}.tar.gz";
+    hash = "sha256-b7GRzdr2B+d1Sx9pFaGmHcQBiz5O7z0v+s7JYcloKUk=";
+  };
+
+  outputs = [
+    "out"
+  ]
+  ++ lib.optionals withDocs [
+    "doc"
+    "man"
+  ];
+
+  nativeBuildInputs = [
+    bison
+    pkg-config
+    python3
+    python3.pkgs.wrapPython
+    wafHook
+  ]
+  ++ lib.optionals withDocs [ asciidoctor ];
+
+  buildInputs = [
+    libcap
+    openssl
+    pps-tools
+  ]
+  ++ lib.optionals withSeccomp [ libseccomp ];
+
+  wafConfigureFlags = [
+    "--pyshebang=${python3.interpreter}"
+    "--refclock=all"
+  ]
+  ++ (
+    if withDocs then
+      [
+        "--enable-doc"
+        "--enable-manpage"
+      ]
+    else
+      [
+        "--disable-doc"
+        "--disable-manpage"
+      ]
+  )
+  ++ lib.optionals withSeccomp [ "--enable-seccomp" ];
+
+  wafBuildFlags = [ "--notests" ];
+
+  wafInstallFlags = [ "--destdir=/" ];
+
+  postFixup = ''
+    wrapPythonPrograms
+  '';
+
+  doCheck = true;
+
+  nativeCheckInputs = [ iana-etc ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    ./waf check
+
+    runHook postCheck
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = directoryListingUpdater { ignoredVersions = "-rc"; };
+
+  meta = {
+    description = "Secure, hardened, and improved implementation of Network Time Protocol";
+    homepage = "https://www.ntpsec.org/";
+    downloadPage = "https://ftp.ntpsec.org/pub/releases/";
+    changelog = "https://gitlab.com/NTPsec/ntpsec/-/blob/NTPsec_${
+      lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
+    }/NEWS.adoc";
+    license = with lib.licenses; [
+      asl20
+      beerware
+      bsd2
+      bsd3
+      bsdOriginal
+      cc-by-40
+      isc
+      mit
+      ntp
+    ];
+    maintainers = with lib.maintainers; [ liberodark ];
+    platforms = lib.platforms.linux;
+    mainProgram = "ntpd";
+  };
+})
