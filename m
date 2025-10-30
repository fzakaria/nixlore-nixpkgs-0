From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fakehttp: init at 0.9.18
Date: Thu, 30 Oct 2025 15:18:53 +0000
Message-ID: <457016.patch.27ea5b1a4615@nixpkgs.nixlore.dev>
In-Reply-To: <457016@nixpkgs.nixlore.dev>
References: <457016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457016/commits/27ea5b1a461525f0bfa92f407a14a73322fb20c0
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fakehttp/package.nix | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/fa/fakehttp/package.nix

diff --git a/pkgs/by-name/fa/fakehttp/package.nix b/pkgs/by-name/fa/fakehttp/package.nix
new file mode 100644
index 000000000000..33629b69fe78
--- /dev/null
+++ b/pkgs/by-name/fa/fakehttp/package.nix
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
+  pname = "fakehttp";
+  version = "0.9.18";
+
+  src = fetchFromGitHub {
+    owner = "MikeWang000000";
+    repo = "FakeHTTP";
+    tag = finalAttrs.version;
+    hash = "sha256-XjWveBsRJq5iNpk3e9lmVKMoB3q5tr4OiNY+kYEqtEE=";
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
+    description = "Obfuscate all your TCP connections into HTTP protocol";
+    homepage = "https://github.com/MikeWang000000/FakeHTTP";
+    changelog = "https://github.com/MikeWang000000/FakeHTTP/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ moraxyc ];
+    mainProgram = "fakehttp";
+    platforms = lib.platforms.linux;
+  };
+})
