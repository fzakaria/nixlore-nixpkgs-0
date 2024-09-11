From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/33] qubes-vmm-linux-stubdom: init at 4.3.0-1
Date: Wed, 11 Sep 2024 15:55:43 +0000
Message-ID: <341215.patch.46f8f679f083@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/46f8f679f08375b0d10ea4a43db2801a3ebb352f
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qu/qubes-vmm-stubdom-linux/package.nix    | 29 +++++++++++++++++++
 pkgs/by-name/qu/qubes-vmm-xen/package.nix     |  1 +
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/qu/qubes-vmm-stubdom-linux/package.nix

diff --git a/pkgs/by-name/qu/qubes-vmm-stubdom-linux/package.nix b/pkgs/by-name/qu/qubes-vmm-stubdom-linux/package.nix
new file mode 100644
index 000000000000..889faab52a7b
--- /dev/null
+++ b/pkgs/by-name/qu/qubes-vmm-stubdom-linux/package.nix
@@ -0,0 +1,29 @@
+# Qubes standard stubdom is too hard to build using nix infrastructure.
+# In the future, it will be better to replace it with NixOS based stubdom, or maybe based on dockerTools build system?
+{fetchurl, stdenv, rpmextract}:
+let
+  version = "4.3.0-1";
+  stubdom = fetchurl {
+    url = "https://ftp.qubes-os.org/repo/yum/r4.3/current-testing/dom0/fc41/rpm/xen-hvm-stubdom-linux-${version}.fc41.x86_64.rpm";
+    hash = "sha256-iVMOuZmqgXIrlKFL+ftoBA3qntKjwB3dmz5KEfra26E=";
+  };
+  stubdom-full = fetchurl {
+    url = "https://ftp.qubes-os.org/repo/yum/r4.3/current-testing/dom0/fc41/rpm/xen-hvm-stubdom-linux-full-${version}.fc41.x86_64.rpm";
+    hash = "sha256-wRHnc9dM5NEIHsiSEjQ1aasD73xdpKEq1IFbfjpn7ag=";
+  };
+in
+stdenv.mkDerivation {
+  name = "qubes-vmm-stubdom-linux";
+  src = null;
+  unpackPhase = "true";
+  buildPhase = "true";
+
+  nativeBuildInputs = [rpmextract];
+
+  installPhase = ''
+    mkdir $out
+    rpmextract ${stubdom}
+    rpmextract ${stubdom-full}
+    mv usr/libexec $out/
+  '';
+}
diff --git a/pkgs/by-name/qu/qubes-vmm-xen/package.nix b/pkgs/by-name/qu/qubes-vmm-xen/package.nix
index b47d46a963b5..6f9d922444a7 100644
--- a/pkgs/by-name/qu/qubes-vmm-xen/package.nix
+++ b/pkgs/by-name/qu/qubes-vmm-xen/package.nix
@@ -6,6 +6,7 @@
   xen,
   python3,
   qubes-seabios,
+  qubes-vmm-stubdom-linux,
   ...
 }@genericDefinition:
 
