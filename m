From: "Dennis Stengele" <dennis@stengele.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcsc-cyberjack: Add udev rules to account for non-root pcscd since 2.4.0
Date: Tue, 22 Sep 2026 17:02:59 +0000
Message-ID: <565927.patch.1549e6e63595@nixpkgs.nixlore.dev>
In-Reply-To: <565927@nixpkgs.nixlore.dev>
References: <565927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565927/commits/1549e6e635959b333faa9e178da2d026fca43d0a
X-GitHub-Login: dstengele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/pc/pcsc-cyberjack/cyberjack.rules | 19 +++++++++++++++++++
 pkgs/by-name/pc/pcsc-cyberjack/package.nix    |  5 ++++-
 2 files changed, 23 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/pc/pcsc-cyberjack/cyberjack.rules

diff --git a/pkgs/by-name/pc/pcsc-cyberjack/cyberjack.rules b/pkgs/by-name/pc/pcsc-cyberjack/cyberjack.rules
new file mode 100644
index 000000000000..3348b6b51e86
--- /dev/null
+++ b/pkgs/by-name/pc/pcsc-cyberjack/cyberjack.rules
@@ -0,0 +1,19 @@
+ATTR{idVendor}=="0c4b", ATTR{idProduct}=="0100", MODE="660", GROUP="pcscd"
+ATTR{idVendor}=="0c4b", ATTR{idProduct}=="0300", MODE="660", GROUP="pcscd"
+ATTR{idVendor}=="0c4b", ATTR{idProduct}=="0400", MODE="660", GROUP="pcscd"
+ATTR{idVendor}=="0c4b", ATTR{idProduct}=="0401", MODE="660", GROUP="pcscd"
+ATTR{idVendor}=="0c4b", ATTR{idProduct}=="0412", MODE="660", GROUP="pcscd"
+ATTR{idVendor}=="0c4b", ATTR{idProduct}=="0485", MODE="660", GROUP="pcscd"
+ATTR{idVendor}=="0c4b", ATTR{idProduct}=="0500", MODE="660", GROUP="pcscd"
+ATTR{idVendor}=="0c4b", ATTR{idProduct}=="0501", MODE="660", GROUP="pcscd"
+ATTR{idVendor}=="0c4b", ATTR{idProduct}=="0502", MODE="660", GROUP="pcscd"
+ATTR{idVendor}=="0c4b", ATTR{idProduct}=="0503", MODE="660", GROUP="pcscd"
+ATTR{idVendor}=="0c4b", ATTR{idProduct}=="0504", MODE="660", GROUP="pcscd"
+ATTR{idVendor}=="0c4b", ATTR{idProduct}=="0505", MODE="660", GROUP="pcscd"
+ATTR{idVendor}=="0c4b", ATTR{idProduct}=="0506", MODE="660", GROUP="pcscd"
+ATTR{idVendor}=="0c4b", ATTR{idProduct}=="0507", MODE="660", GROUP="pcscd"
+ATTR{idVendor}=="0c4b", ATTR{idProduct}=="0525", MODE="660", GROUP="pcscd"
+ATTR{idVendor}=="0c4b", ATTR{idProduct}=="0580", MODE="660", GROUP="pcscd"
+ATTR{idVendor}=="0c4b", ATTR{idProduct}=="2000", MODE="660", GROUP="pcscd"
+ATTR{idVendor}=="0c4b", ATTR{idProduct}=="0551", MODE="660", GROUP="pcscd"
+ATTR{idVendor}=="0c4b", ATTR{idProduct}=="2002", MODE="660", GROUP="pcscd"
diff --git a/pkgs/by-name/pc/pcsc-cyberjack/package.nix b/pkgs/by-name/pc/pcsc-cyberjack/package.nix
index 8fe7d8722d0a..ac69aa9a669c 100644
--- a/pkgs/by-name/pc/pcsc-cyberjack/package.nix
+++ b/pkgs/by-name/pc/pcsc-cyberjack/package.nix
@@ -47,7 +47,10 @@ stdenv.mkDerivation rec {
     "--bindir=${placeholder "tools"}/bin"
   ];
 
-  postInstall = "make -C tools/cjflash install";
+  postInstall = ''
+    make -C tools/cjflash install
+    install -Dm644 ${./cyberjack.rules} $out/lib/udev/rules.d/93-cyberjack.rules
+  '';
 
   meta = {
     description = "REINER SCT cyberJack USB chipcard reader user space driver";
