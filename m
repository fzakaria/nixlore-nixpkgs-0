From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/26] freebsd.wpa_supplicant: init
Date: Fri, 06 Mar 2026 20:16:24 +0000
Message-ID: <497339.patch.ac26dc738567@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/ac26dc7385672e7d14b2f86f699e9f194e4786ba
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Audrey Dutcher <audrey@rhelmot.io>
---
 .../bsd/freebsd/pkgs/wpa_supplicant.nix           | 15 +++++++++++++++
 1 file changed, 15 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/wpa_supplicant.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/wpa_supplicant.nix b/pkgs/os-specific/bsd/freebsd/pkgs/wpa_supplicant.nix
new file mode 100644
index 000000000000..144c714e7a41
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/wpa_supplicant.nix
@@ -0,0 +1,15 @@
+{
+  mkDerivation,
+  libpcap,
+  openssl,
+}:
+mkDerivation {
+  path = "usr.sbin/wpa";
+  extraPaths = [
+    "contrib/wpa"
+  ];
+  buildInputs = [
+    libpcap
+    openssl
+  ];
+}
