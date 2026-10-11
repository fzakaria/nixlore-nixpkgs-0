From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gpclient: 2.6.5 -> 3.0.5
Date: Sun, 11 Oct 2026 23:03:52 +0000
Message-ID: <573002.patch.a5f5eef6c856@nixpkgs.nixlore.dev>
In-Reply-To: <573002@nixpkgs.nixlore.dev>
References: <573002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573002/commits/a5f5eef6c856600927034909d09f7874cfba9300
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide runtime tools for diagnostics and device collection.
Use the upstream CLI installer for the relocatable Darwin OpenConnect
library, and update diagnostics and sandbox test adjustments.
---
 .../gp/gpclient/diagnostics-runtime.patch     | 43 +++++++++++++
 pkgs/by-name/gp/gpclient/package.nix          | 64 ++++++++++++-------
 2 files changed, 84 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/by-name/gp/gpclient/diagnostics-runtime.patch

diff --git a/pkgs/by-name/gp/gpclient/diagnostics-runtime.patch b/pkgs/by-name/gp/gpclient/diagnostics-runtime.patch
new file mode 100644
index 000000000000..ed417fcb386b
--- /dev/null
+++ b/pkgs/by-name/gp/gpclient/diagnostics-runtime.patch
@@ -0,0 +1,43 @@
+Use Nix's shell and provide the diagnostic collector's runtime tools.
+Prefer packaged tools while preserving the caller's PATH for host probes.
+
+diff --git a/apps/gpclient/src/diagnostics.rs b/apps/gpclient/src/diagnostics.rs
+--- a/apps/gpclient/src/diagnostics.rs
++++ b/apps/gpclient/src/diagnostics.rs
+@@ -164,7 +164,7 @@
+ 
+ impl DiagnosticsArgs {
+   pub(crate) async fn run(&self, version: &str) -> anyhow::Result<()> {
+-    let mut child = Command::new("/bin/sh")
++    let mut child = Command::new("@runtimeShell@")
+       .args(["-s", "--", "--client-version", version, "--client-path"])
+       .arg(std::env::current_exe().context("Cannot locate gpclient")?)
+       .arg("--auth-path")
+diff --git a/scripts/collect-diagnostics.sh b/scripts/collect-diagnostics.sh
+--- a/scripts/collect-diagnostics.sh
++++ b/scripts/collect-diagnostics.sh
+@@ -4,6 +4,7 @@
+ umask 077
+ LC_ALL=C
+ export LC_ALL
++export PATH="@runtimePath@:$PATH"
+ GP_DIAGNOSTICS_HOME=$(printf '%s' "${HOME:-}" | tr '\000-\037\177' ' ')
+ export GP_DIAGNOSTICS_HOME
+ client_version= client_path= auth_path= gui_path= output=
+diff --git a/apps/gpclient/tests/diagnostics.rs b/apps/gpclient/tests/diagnostics.rs
+--- a/apps/gpclient/tests/diagnostics.rs
++++ b/apps/gpclient/tests/diagnostics.rs
+@@ -51,7 +51,12 @@
+   assert!(!String::from_utf8_lossy(&output.stderr).contains("unexpected-recursion"));
+   let report: serde_json::Value = serde_json::from_str(&text).unwrap();
+   assert_eq!(report["schema_version"], 1);
+-  assert_eq!(report["fields"]["os"]["value"], "Linux");
++  let os = if cfg!(target_os = "macos") {
++    "Darwin"
++  } else {
++    "Linux"
++  };
++  assert_eq!(report["fields"]["os"]["value"], os);
+   assert_eq!(report["fields"]["gpclient_path"]["status"], "ok");
+   for field in ["gpauth_path", "gpauth_version", "gpgui_path", "gpgui_version"] {
+     assert_eq!(report["fields"][field]["status"], "unavailable");
diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index 0d449a6b1306..eaeb22ec759b 100644
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ b/pkgs/by-name/gp/gpclient/package.nix
@@ -8,6 +8,7 @@
   automake,
   cairo,
   coreutils,
+  darwin,
   gawk,
   glib,
   glib-networking,
@@ -29,27 +30,49 @@
   openssl,
   p11-kit,
   pango,
+  pciutils,
   perl,
   pkg-config,
+  replaceVars,
+  runtimeShell,
   systemd,
   unixtools,
   zlib,
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
+let
+  runtimePath = lib.makeBinPath (
+    [
+      coreutils
+      gawk
+      unixtools.ps
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      iproute2
+      pciutils # lspci
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.DarwinTools # sw_vers
+    ]
+    ++ lib.optionals withSystemd [
+      systemd # resolvectl, systemctl, systemd-detect-virt
+    ]
+  );
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gpclient";
-  version = "2.6.5";
+  version = "3.0.5";
 
   src = fetchFromGitHub {
     owner = "yuezk";
     repo = "GlobalProtect-openconnect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WCCSd20qkDtJ88ru+ufFZrNQZSKkCzYo5fZpbB7Sn7o=";
+    hash = "sha256-QQPi7ex/VwVhyBrgRaJugJog7x3WbatDgD7gdNkmxr0=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-6+x5SRQHIchtkdYZAZl+b28hMCaiQHrp9i3tMsN3DhE=";
+  cargoHash = "sha256-bMLbvofHnGOcydcLJVZJt54sAXLPayNu8hl2zETx8uI=";
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--use-github-releases" ];
@@ -71,6 +94,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     autoconf
     automake
     libtool
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.sigtool
   ];
   buildInputs = [
     glib
@@ -98,24 +124,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Fail in sandbox because netdev tries to read SystemConfiguration
     "--skip=connect::args::tests::deprecated_profile_override_flags_do_not_affect_os_profile"
     "--skip=connect::args::tests::stdin_host_id_sets_profile_runtime_identity_seed"
-    "--skip=hip::tests::host_info_os_vendor_is_linux_for_linux_profile"
-    "--skip=hip::tests::host_info_os_vendor_is_apple_for_mac_profile"
-    "--skip=hip::tests::host_info_os_vendor_is_microsoft_for_windows_profile"
-    "--skip=hip::tests::host_info_host_id_comes_from_os_profile"
-    "--skip=hip::tests::host_info_host_id_independent_of_runtime_for_each_os"
-    "--skip=hip::tests::hip_os_version_argument_is_ignored"
-    "--skip=hip::tests::host_id_argument_sets_profile_runtime_identity"
-    "--skip=hip::tests::host_info_uses_host_id_argument_for_native_profile"
+    "--skip=connect::flow_tests::"
     "--skip=session::tests::builds_session_context_from_os_profile"
   ];
 
-  postPatch = ''
-    substituteInPlace crates/openconnect/src/vpn_utils.rs \
-      --replace-fail /usr/local/libexec/gpclient/vpnc-script $out/libexec/gpclient/vpnc-script \
-      --replace-fail /usr/libexec/gpclient/vpnc-script $out/libexec/gpclient/vpnc-script \
-      --replace-fail /usr/local/libexec/gpclient/hipreport.sh $out/libexec/gpclient/hipreport.sh \
-      --replace-fail /usr/libexec/gpclient/hipreport.sh $out/libexec/gpclient/hipreport.sh
+  patches = [
+    (replaceVars ./diagnostics-runtime.patch {
+      inherit runtimeShell runtimePath;
+    })
+  ];
 
+  postPatch = ''
     substituteInPlace crates/common/src/constants.rs \
       --replace-fail /usr/bin/gpauth ${gpauth}/bin/gpauth \
       --replace-fail /opt/homebrew/bin/gpauth ${gpauth}/bin/gpauth \
@@ -127,12 +146,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   postInstall = ''
-    cp -r packaging/files/usr/libexec $out/libexec
-
-    substituteInPlace $out/libexec/gpclient/hipreport.sh \
-      --replace-fail /usr/bin/gpclient $out/bin/gpclient \
-      --replace-fail /opt/homebrew/bin/gpclient $out/bin/gpclient \
-      --replace-fail /usr/local/bin/gpclient $out/bin/gpclient
+    # Install the supporting files, including the relocatable Darwin OpenConnect library.
+    make install-gpclient PREFIX="$out" CARGO_RELEASE_DIR="$releaseDir"
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace $out/libexec/gpclient/vpnc-script \
@@ -185,7 +200,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   postFixup = ''
+    # Collectors use GP_COMMAND_PATH instead of PATH.
     wrapProgram "$out/bin/gpclient" \
+      --prefix PATH : "${runtimePath}" \
+      --prefix GP_COMMAND_PATH : "${runtimePath}" \
       --prefix GIO_EXTRA_MODULES : ${glib-networking}/lib/gio/modules
   '';
 })
