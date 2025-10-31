From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fakesip: init at 0.9.1
Date: Fri, 31 Oct 2025 05:12:26 +0000
Message-ID: <457160.patch.14d0327e9c45@nixpkgs.nixlore.dev>
In-Reply-To: <457160@nixpkgs.nixlore.dev>
References: <457160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457160/commits/14d0327e9c459d5d353e24890f3c0e0b6c8bd618
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fakesip/package.nix | 50 +++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/fa/fakesip/package.nix

diff --git a/pkgs/by-name/fa/fakesip/package.nix b/pkgs/by-name/fa/fakesip/package.nix
new file mode 100644
index 000000000000..a0ce111a7d5f
--- /dev/null
+++ b/pkgs/by-name/fa/fakesip/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libnetfilter_queue,
+  libnfnetlink,
+  libmnl,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fakesip";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "MikeWang000000";
+    repo = "FakeSIP";
+    tag = finalAttrs.version;
+    hash = "sha256-iY9EAvy4E6aM59B1sn9d0xoUMdOsX75LslVzB/Cf5XM=";
+  };
+
+  buildInputs = [
+    libnetfilter_queue
+    libnfnetlink
+    libmnl
+  ];
+
+  makeFlags = [
+    "CROSS_PREFIX=${stdenv.cc.targetPrefix}"
+    "VERSION=${finalAttrs.version}"
+  ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Disguise your UDP traffic as SIP protocol to evade DPI detection";
+    homepage = "https://github.com/MikeWang000000/FakeSIP";
+    changelog = "https://github.com/MikeWang000000/FakeSIP/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ moraxyc ];
+    mainProgram = "fakesip";
+    platforms = lib.platforms.linux;
+  };
+})
