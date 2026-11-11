From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] odhcpd: init at 0-unstable-2026-11-08
Date: Wed, 11 Nov 2026 04:34:41 +0000
Message-ID: <586551.patch.fd8f050eef7c@nixpkgs.nixlore.dev>
In-Reply-To: <586551@nixpkgs.nixlore.dev>
References: <586551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586551/commits/fd8f050eef7c1906c86c9e684a41c99e3e7725c6
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/od/odhcpd/package.nix | 53 ++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/od/odhcpd/package.nix

diff --git a/pkgs/by-name/od/odhcpd/package.nix b/pkgs/by-name/od/odhcpd/package.nix
new file mode 100644
index 000000000000..601de8aeed1c
--- /dev/null
+++ b/pkgs/by-name/od/odhcpd/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  cmake,
+  json_c,
+  libnl-tiny,
+  libubox,
+  ubus,
+  uci,
+  unstableGitUpdater,
+  withDhcpv4 ? true,
+  withUbus ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "odhcpd";
+  version = "0-unstable-2026-11-08";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchgit {
+    url = "https://git.openwrt.org/project/odhcpd.git";
+    rev = "f97b5d335c513cedd5b81ef9f39bdc799de8f535";
+    hash = "sha256-0FzNElifbL/YRrprErROSSE9tpox/cSz3f9IXTLSmSk=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    json_c
+    libnl-tiny
+    libubox
+    uci
+  ]
+  ++ lib.optional withUbus ubus;
+
+  cmakeFlags = [
+    (lib.cmakeBool "UBUS" withUbus)
+    (lib.cmakeBool "DHCPV4_SUPPORT" withDhcpv4)
+  ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Embedded DHCP, DHCPv6 and router advertisement server for OpenWrt";
+    homepage = "https://openwrt.org/docs/techref/odhcpd";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ savyajha ];
+    platforms = lib.platforms.linux;
+    mainProgram = "odhcpd";
+  };
+})
