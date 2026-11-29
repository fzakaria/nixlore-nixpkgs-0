From: "Birk Skyum" <birk.skyum@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fastrpc: init at 1.0.10
Date: Sun, 29 Nov 2026 21:15:38 +0000
Message-ID: <595228.patch.a0041c873944@nixpkgs.nixlore.dev>
In-Reply-To: <595228@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228/commits/a0041c87394422b650b69e87964759ce1fd1fb65
X-GitHub-Login: birkskyum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastrpc/package.nix | 77 +++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/fa/fastrpc/package.nix

diff --git a/pkgs/by-name/fa/fastrpc/package.nix b/pkgs/by-name/fa/fastrpc/package.nix
new file mode 100644
index 000000000000..6a3e1bb33218
--- /dev/null
+++ b/pkgs/by-name/fa/fastrpc/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  acl,
+  libbsd,
+  libyaml,
+  runtimeShell,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fastrpc";
+  version = "1.0.10";
+
+  src = fetchFromGitHub {
+    owner = "qualcomm";
+    repo = "fastrpc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jW8AwGBOcBpFfNKdDCoQG54sJUVGhL1j41xtklP8xj8=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    libbsd
+    libyaml
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  postPatch = ''
+    substituteInPlace files/60-fastrpc.rules \
+      --replace-fail "/bin/setfacl" "${lib.getExe' acl "setfacl"}" \
+      --replace-fail "/bin/sh" "${runtimeShell}"
+  '';
+
+  preAutoreconf = ''
+    mkdir -p m4
+  '';
+
+  configureFlags = [
+    "--sbindir=${placeholder "out"}/bin"
+    "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
+    "--with-udevrulesdir=${placeholder "out"}/lib/udev/rules.d"
+    "--with-sysusersdir=${placeholder "out"}/lib/sysusers.d"
+    "--with-config-base-dir=/run/current-system/sw/share/qcom"
+  ];
+
+  enableParallelBuilding = true;
+
+  # The daemons and tools dlopen lib*_default_listener.so.1 and lib*dsprpc.so.1
+  # from $out/lib without a direct DT_NEEDED entry, so keep $out/lib in RUNPATH.
+  postFixup = ''
+    for bin in adsprpcd cdsprpcd sdsprpcd gdsprpcd fastrpc_test fastrpc-healthcheck; do
+      patchelf --add-rpath "$out/lib" "$out/bin/$bin"
+    done
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Qualcomm FastRPC libraries, DSP RPC daemons, and tools for Hexagon DSPs";
+    homepage = "https://github.com/qualcomm/fastrpc";
+    changelog = "https://github.com/qualcomm/fastrpc/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ birkskyum ];
+    platforms = [ "aarch64-linux" ];
+    mainProgram = "fastrpc-healthcheck";
+  };
+})
