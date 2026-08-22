From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libcap_ng: document why cap-audit is not enabled
Date: Sat, 22 Aug 2026 15:19:33 +0000
Message-ID: <555423.patch.b5949daf36b3@nixpkgs.nixlore.dev>
In-Reply-To: <555423@nixpkgs.nixlore.dev>
References: <555423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555423/commits/b5949daf36b34855b7b0bdace43b77097d0a3f6d
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcap_ng/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/li/libcap_ng/package.nix b/pkgs/by-name/li/libcap_ng/package.nix
index cecde38e244f..cda180fb5d72 100644
--- a/pkgs/by-name/li/libcap_ng/package.nix
+++ b/pkgs/by-name/li/libcap_ng/package.nix
@@ -58,6 +58,20 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   configureFlags = [
+    # cap_audit is deliberately not enabled here.
+    # First, it'd create a cyclic dependency on audit, which we want to avoid.
+    # Second, it requires a vmlinux.h for utils/cap-audit/cap_audit.bpf.c
+    # The vmlinux.h header can either be generated from the running kernel of the build system
+    # (which does not work on cross with a non-linux build machine, and is never reproducible),
+    # or it can be supplied to configure by path (necessitating a dependency on a specific linux kernel).
+    # A compromise could be introducing a cap_audit package as part of linuxPackages set,
+    # but the cost on CI would not be insignificant due to that being built once per kernel.
+    # All current options are bad in their own way, so this stays disabled until we have a proper
+    # solution for vmlinux.h to not rebuild the world, or provably a user requiring this.
+    # "--enable-cap-audit"
+    # "--with-vmlinux-h=provided"
+    # "--with-vmlinux-h-path="
+
     (lib.withFeature withPython "python")
     "--with-capability_header='${linuxHeaders}/include/linux/capability.h'" # required to link bindings
   ];
