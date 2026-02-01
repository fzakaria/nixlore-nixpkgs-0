From: "nix-julia" <nix-julia@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnstt: init at 0-unstable-2026-01-25
Date: Sun, 01 Feb 2026 16:47:35 +0000
Message-ID: <485967.patch.defcec98a543@nixpkgs.nixlore.dev>
In-Reply-To: <485967@nixpkgs.nixlore.dev>
References: <485967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485967/commits/defcec98a543504014a1f291b9bc73177af93024
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnstt/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/dn/dnstt/package.nix

diff --git a/pkgs/by-name/dn/dnstt/package.nix b/pkgs/by-name/dn/dnstt/package.nix
new file mode 100644
index 000000000000..142ae471eaf4
--- /dev/null
+++ b/pkgs/by-name/dn/dnstt/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchgit,
+}:
+buildGoModule {
+  pname = "dnstt";
+  version = "0-unstable-2026-01-25";
+  src = fetchgit {
+    url = "https://www.bamsoftware.com/git/dnstt.git";
+    rev = "e5e873bd64d9e3edefb8978175572730494f89a8";
+    hash = "sha256-PrRbPRn9sthuM3Rmo8QDX1WBaiLMTsl/05uKh8oYlEc=";
+  };
+  vendorHash = "sha256-fWH2pwLRDemFZP3yqxG15YpvdtyIjJvpmLckhaloMvA=";
+
+  subPackages = [
+    "dnstt-server"
+    "dnstt-client"
+  ];
+
+  meta = {
+    description = "A DNS tunnel that can use DNS over HTTPS (DoH) and DNS over TLS (DoT) resolvers";
+    homepage = "https://www.bamsoftware.com/software/dnstt";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ nix-julia ];
+    platforms = lib.platforms.linux;
+  };
+}
