From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpclient: fix build in darwin sandbox
Date: Tue, 11 Aug 2026 23:51:37 +0000
Message-ID: <551680.patch.8201374f529e@nixpkgs.nixlore.dev>
In-Reply-To: <551680@nixpkgs.nixlore.dev>
References: <551680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551680/commits/8201374f529e7a8e70e0625ae922ecc2e2b050fe
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpclient/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index 066f21314e26..298550f140d5 100644
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ b/pkgs/by-name/gp/gpclient/package.nix
@@ -84,6 +84,21 @@ rustPlatform.buildRustPackage {
     pango
   ];
 
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Fail in sandbox because netdev tries to read SystemConfiguration
+    "--skip=connect::args::tests::deprecated_profile_override_flags_do_not_affect_os_profile"
+    "--skip=connect::args::tests::stdin_host_id_sets_profile_runtime_identity_seed"
+    "--skip=hip::tests::host_info_os_vendor_is_linux_for_linux_profile"
+    "--skip=hip::tests::host_info_os_vendor_is_apple_for_mac_profile"
+    "--skip=hip::tests::host_info_os_vendor_is_microsoft_for_windows_profile"
+    "--skip=hip::tests::host_info_host_id_comes_from_os_profile"
+    "--skip=hip::tests::host_info_host_id_independent_of_runtime_for_each_os"
+    "--skip=hip::tests::hip_os_version_argument_is_ignored"
+    "--skip=hip::tests::host_id_argument_sets_profile_runtime_identity"
+    "--skip=hip::tests::host_info_uses_host_id_argument_for_native_profile"
+    "--skip=session::tests::builds_session_context_from_os_profile"
+  ];
+
   postPatch = ''
     substituteInPlace crates/openconnect/src/vpn_utils.rs \
       --replace-fail /usr/local/libexec/gpclient/vpnc-script $out/libexec/gpclient/vpnc-script \
