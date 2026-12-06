From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pil-squasher: init at 0-unstable-2024-06-11
Date: Sun, 06 Dec 2026 17:27:22 +0000
Message-ID: <598380.patch.6aeae30f8402@nixpkgs.nixlore.dev>
In-Reply-To: <598380@nixpkgs.nixlore.dev>
References: <598380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598380/commits/6aeae30f84028e0fa6924c5ec0d319bbb8a7005c
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/pi/pil-squasher/package.nix | 30 ++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/pi/pil-squasher/package.nix

diff --git a/pkgs/by-name/pi/pil-squasher/package.nix b/pkgs/by-name/pi/pil-squasher/package.nix
new file mode 100644
index 000000000000..1e759341a033
--- /dev/null
+++ b/pkgs/by-name/pi/pil-squasher/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation {
+  pname = "pil-squasher";
+  version = "0-unstable-2024-06-11";
+
+  src = fetchFromGitHub {
+    owner = "linux-msm";
+    repo = "pil-squasher";
+    rev = "3c9f8b8756ba6e4dbf9958570fd4c9aea7a70cf4";
+    hash = "sha256-MEW85w3RQhY3tPaWtH7OO22VKZrjwYUWBWnF3IF4YC0=";
+  };
+
+  makeFlags = [ "prefix=${placeholder "out"}" ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Convert split mdt + b%02d files into an mbn file";
+    homepage = "https://github.com/linux-msm/pil-squasher";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "pil-squasher";
+    platforms = lib.platforms.linux;
+  };
+}
