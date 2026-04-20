From: "Jeffrey Benjamin Brown" <jeffbrown.the@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] serialosc: init at 1.4.7
Date: Mon, 20 Apr 2026 01:26:56 +0000
Message-ID: <511616.patch.cba7b0fdd268@nixpkgs.nixlore.dev>
In-Reply-To: <511616@nixpkgs.nixlore.dev>
References: <511616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511616/commits/cba7b0fdd2680ef2f3e394a0d2b226bacb494786
X-GitHub-Login: JeffreyBenjaminBrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Multi-device, Bonjour-capable OSC server for monome devices.

https://monome.org
https://github.com/monome/serialosc

ISC licensed. Depends on libmonome (added in the previous commit),
liblo, libuv, and avahi-compat. The daemon dlopens libdns_sd.so at
runtime for zeroconf, so the installed binary is wrapped to put
avahi-compat on LD_LIBRARY_PATH.
---
 pkgs/by-name/se/serialosc/package.nix | 69 +++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/se/serialosc/package.nix

diff --git a/pkgs/by-name/se/serialosc/package.nix b/pkgs/by-name/se/serialosc/package.nix
new file mode 100644
index 000000000000..5f295795c5b6
--- /dev/null
+++ b/pkgs/by-name/se/serialosc/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3,
+  wafHook,
+  pkg-config,
+  git,
+  makeWrapper,
+  libmonome,
+  liblo,
+  libuv,
+  avahi-compat,
+  udev,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "serialosc";
+  version = "1.4.7";
+
+  src = fetchFromGitHub {
+    owner = "monome";
+    repo = "serialosc";
+    rev = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-zglwhRXKJCvVwGIj+72ZUUxzhHaFHVggMrJunDcY2UE=";
+  };
+
+  # Upstream's wscript calls `git rev-parse` unconditionally but only
+  # catches CalledProcessError, not FileNotFoundError. Including git
+  # here keeps the call from raising an unhandled exception when the
+  # build runs outside a git checkout.
+  nativeBuildInputs = [
+    python3
+    wafHook
+    pkg-config
+    git
+    makeWrapper
+  ];
+
+  buildInputs = [
+    libmonome
+    liblo
+    libuv
+    avahi-compat
+    udev
+  ];
+
+  # serialosc calls `dlopen("libdns_sd.so")` at runtime for its
+  # zeroconf/Bonjour code. Wrap the daemon so LD_LIBRARY_PATH covers
+  # avahi-compat's lib dir; otherwise the dlopen silently fails and
+  # LAN-visible device advertisement is disabled.
+  postInstall = ''
+    wrapProgram $out/bin/serialoscd \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ avahi-compat ]}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Multi-device, Bonjour-capable OSC server for monome devices";
+    homepage = "https://github.com/monome/serialosc";
+    license = lib.licenses.isc;
+    platforms = lib.platforms.linux;
+    mainProgram = "serialoscd";
+    maintainers = with lib.maintainers; [ ];
+  };
+})
