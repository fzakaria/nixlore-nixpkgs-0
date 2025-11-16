From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rmtfs: init at 1.1.1
Date: Sun, 16 Nov 2025 15:48:34 +0000
Message-ID: <462279.patch.5699a849a7cd@nixpkgs.nixlore.dev>
In-Reply-To: <462279@nixpkgs.nixlore.dev>
References: <462279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462279/commits/5699a849a7cdfd2c6e06bd4935c06e670e90b0c0
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmtfs/package.nix | 36 +++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/rm/rmtfs/package.nix

diff --git a/pkgs/by-name/rm/rmtfs/package.nix b/pkgs/by-name/rm/rmtfs/package.nix
new file mode 100644
index 000000000000..fe169597074a
--- /dev/null
+++ b/pkgs/by-name/rm/rmtfs/package.nix
@@ -0,0 +1,36 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  udev,
+  qrtr,
+  qmic,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rmtfs";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "andersson";
+    repo = "rmtfs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-00KOjdkwcAER261lleSl7OVDEAEbDyW9MWxDd0GI8KA=";
+  };
+
+  buildInputs = [
+    udev
+    qrtr
+    qmic
+  ];
+
+  installFlags = [ "prefix=$(out)" ];
+
+  meta = with lib; {
+    maintainers = with maintainers; [ matthewcroughan ];
+    description = "Qualcomm Remote Filesystem Service";
+    homepage = "https://github.com/linux-msm/rmtfs";
+    license = licenses.bsd3;
+    platforms = platforms.aarch64;
+  };
+})
