From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmtfs: init at 1.1.1
Date: Fri, 31 Oct 2025 07:54:26 +0000
Message-ID: <457181.patch.23390cbe951c@nixpkgs.nixlore.dev>
In-Reply-To: <457181@nixpkgs.nixlore.dev>
References: <457181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457181/commits/23390cbe951c46ef2ae442593a8a610f4c100d20
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/rm/rmtfs/package.nix | 39 +++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/rm/rmtfs/package.nix

diff --git a/pkgs/by-name/rm/rmtfs/package.nix b/pkgs/by-name/rm/rmtfs/package.nix
new file mode 100644
index 000000000000..6bbb802a1927
--- /dev/null
+++ b/pkgs/by-name/rm/rmtfs/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  qrtr,
+  udev,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rmtfs";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "linux-msm";
+    repo = "rmtfs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ehd8SbKNOpyVoF9oc7e5uYmJOHI+Q6woLyvwO8hhKEc=";
+  };
+
+  buildInputs = [
+    qrtr
+    udev
+  ];
+
+  makeFlags = [
+    "prefix=$(out)"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Qualcomm Remote Filesystem Service Implementation";
+    homepage = "https://github.com/linux-msm/rmtfs";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "rmtfs";
+  };
+})
