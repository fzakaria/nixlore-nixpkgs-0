From: "rucadi" <ruben.cano96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] activemq-cpp: init at 3.9.5
Date: Thu, 10 Sep 2026 15:07:25 +0000
Message-ID: <561940.patch.e06fdc5854c3@nixpkgs.nixlore.dev>
In-Reply-To: <561940@nixpkgs.nixlore.dev>
References: <561940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561940/commits/e06fdc5854c3c269381068a897958c92ed55e399
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/activemq-cpp/package.nix | 52 ++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ac/activemq-cpp/package.nix

diff --git a/pkgs/by-name/ac/activemq-cpp/package.nix b/pkgs/by-name/ac/activemq-cpp/package.nix
new file mode 100644
index 000000000000..6f4094a002f2
--- /dev/null
+++ b/pkgs/by-name/ac/activemq-cpp/package.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  autoconf,
+  automake,
+  libtool,
+  pkg-config,
+  boost,
+  libuuid,
+  apr,
+  openssl,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "activemq-cpp";
+  version = "3.9.5";
+
+  src = fetchurl {
+    url = "mirror://apache/activemq/activemq-cpp/${finalAttrs.version}/activemq-cpp-library-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-WFgQbyG7VB1aOUeQZzGiGHsA3JGHD6TgKGagPpi+opI=";
+  };
+
+  buildInputs = [
+    boost
+    libuuid
+    apr
+    openssl
+  ];
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+    pkg-config
+  ];
+
+  postInstall = ''
+    ln -s $out/include/activemq-cpp-${finalAttrs.version}/* $out/include/
+  '';
+
+  meta = {
+    homepage = "https://activemq.apache.org/";
+    description = "ActiveMQ CPP is a messaging library that can use multiple protocols to talk to a MOM (e.g. ActiveMQ).";
+    license = lib.licenses.asl20;
+    mainProgram = "activemqcpp-config";
+    maintainers = [ lib.maintainers.rucadi ];
+    platforms = lib.platforms.unix;
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+})
