From: "Devan Carpenter" <devan@informatics.coop>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] generate-ipv6-address: init at 0.1
Date: Mon, 24 Aug 2026 08:24:57 +0000
Message-ID: <555980.patch.5d34a90f9638@nixpkgs.nixlore.dev>
In-Reply-To: <555980@nixpkgs.nixlore.dev>
References: <555980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555980/commits/5d34a90f96385f6191a566ff33eb9bb46a53683e
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ge/generate-ipv6-address/package.nix      | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ge/generate-ipv6-address/package.nix

diff --git a/pkgs/by-name/ge/generate-ipv6-address/package.nix b/pkgs/by-name/ge/generate-ipv6-address/package.nix
new file mode 100644
index 000000000000..b09650349751
--- /dev/null
+++ b/pkgs/by-name/ge/generate-ipv6-address/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "generate-ipv6-address";
+  version = "0.1";
+
+  src = fetchurl {
+    url = "https://www.irif.fr/~jch/software/files/generate-ipv6-address-0.1.tar.gz";
+    hash = "sha256-4TVtJF1fiR+jm3lqii3u/aqJ8IEw3JejeHOMpe2aIPo=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = {
+    description = "Utility to generate IPv6 addresses according to RFC 4193";
+    mainProgram = "generate-ipv6-address";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dvn0 ];
+  };
+})
