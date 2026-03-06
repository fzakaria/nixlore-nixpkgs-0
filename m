From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/26] freebsd.acpi: init
Date: Fri, 06 Mar 2026 20:16:18 +0000
Message-ID: <497339.patch.18906f859805@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/18906f859805f632897c381f717ac09da1984ed5
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/acpi.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/acpi.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/acpi.nix b/pkgs/os-specific/bsd/freebsd/pkgs/acpi.nix
new file mode 100644
index 000000000000..a291d53d59f0
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/acpi.nix
@@ -0,0 +1,13 @@
+{
+  mkDerivation,
+  flex,
+  byacc,
+}:
+mkDerivation {
+  path = "usr.sbin/acpi";
+  extraPaths = [ "sys/contrib/dev/acpica" ];
+  extraNativeBuildInputs = [
+    flex
+    byacc
+  ];
+}
