From: "aaron" <ivnc80ii@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nitrokey-app2: patch to be able to change pin successfully of connected nitrokey and solve issue #583987
Date: Mon, 07 Dec 2026 23:14:55 +0000
Message-ID: <598998.patch.3baa13d66a41@nixpkgs.nixlore.dev>
In-Reply-To: <598998@nixpkgs.nixlore.dev>
References: <598998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598998/commits/3baa13d66a415d4a23325dcc64e602aba6fb7c35
X-GitHub-Login: aarontrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-nitrokey-transport.patch              | 29 +++++++++++++++++++
 pkgs/by-name/ni/nitrokey-app2/package.nix     | 18 +++++++-----
 2 files changed, 40 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/ni/nitrokey-app2/fix-nitrokey-transport.patch

diff --git a/pkgs/by-name/ni/nitrokey-app2/fix-nitrokey-transport.patch b/pkgs/by-name/ni/nitrokey-app2/fix-nitrokey-transport.patch
new file mode 100644
index 000000000000..11b3ac268d17
--- /dev/null
+++ b/pkgs/by-name/ni/nitrokey-app2/fix-nitrokey-transport.patch
@@ -0,0 +1,29 @@
+--- a/nitrokeyapp/device_data.py
++++ b/nitrokeyapp/device_data.py
+@@ -9 +9 @@
+-from nitrokey.trussed import Model, TrussedBase, TrussedBootloader, TrussedDevice, Uuid, Version
++from nitrokey.trussed import Model, Transport, TrussedBase, TrussedBootloader, TrussedDevice, Uuid, Version
+@@ -61,6 +61,7 @@
+     def list(cls) -> List["DeviceData"]:
+         use_ccid = should_use_ccid()
++        transport = Transport.CCID if use_ccid else None
+ 
+-        nk3_devices = [cls(dev, use_ccid) for dev in nk3.list(use_ccid, exclusive=True)]
+-        nkpk_devices = [cls(dev, use_ccid) for dev in nkpk.list(use_ccid, exclusive=True)]
++        nk3_devices = [cls(dev, use_ccid) for dev in nk3.list(transport, exclusive=True)]
++        nkpk_devices = [cls(dev, use_ccid) for dev in nkpk.list(transport, exclusive=True)]
+         return nk3_devices + nkpk_devices
+--- a/nitrokeyapp/settings_tab/worker.py
++++ b/nitrokeyapp/settings_tab/worker.py
+@@ -29 +29 @@
+-            ctap2 = Ctap2(device.device)
++            ctap2 = Ctap2(device.ctaphid_device())
+@@ -81 +81 @@
+-            ctap2 = Ctap2(device.device)
++            ctap2 = Ctap2(device.ctaphid_device())
+@@ -88 +88 @@
+-            ctap2 = Ctap2(device.device)
++            ctap2 = Ctap2(device.ctaphid_device())
+@@ -162 +162 @@
+-            ctap2 = Ctap2(device.device)
++            ctap2 = Ctap2(device.ctaphid_device())
diff --git a/pkgs/by-name/ni/nitrokey-app2/package.nix b/pkgs/by-name/ni/nitrokey-app2/package.nix
index 7beed7128073..582a84c9048a 100644
--- a/pkgs/by-name/ni/nitrokey-app2/package.nix
+++ b/pkgs/by-name/ni/nitrokey-app2/package.nix
@@ -56,14 +56,18 @@ python3Packages.buildPythonApplication rec {
     "nitrokeyapp"
   ];
 
+  patches = [
+    ./fix-nitrokey-transport.patch
+  ];
+
   postPatch = ''
-  substituteInPlace nitrokeyapp/utils.py \
-    --replace-fail \
-      "from nitrokey.trussed import should_default_ccid" \
-      "from nitrokey.trussed import Transport, recommended_transport" \
-    --replace-fail \
-      "return should_default_ccid()" \
-      "return recommended_transport() == Transport.CCID"
+    substituteInPlace nitrokeyapp/utils.py \
+      --replace-fail \
+        "from nitrokey.trussed import should_default_ccid" \
+        "from nitrokey.trussed import Transport, recommended_transport" \
+      --replace-fail \
+        "return should_default_ccid()" \
+        "return recommended_transport() == Transport.CCID"
   '';
 
   postInstall = ''
