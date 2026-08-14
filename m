From: "Udo Sauer" <fernsehmuell@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anker-powerconf-c200-linux-tools: init at 0.1.0
Date: Fri, 14 Aug 2026 18:17:40 +0000
Message-ID: <552728.patch.d2f3663a7352@nixpkgs.nixlore.dev>
In-Reply-To: <552728@nixpkgs.nixlore.dev>
References: <552728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552728/commits/d2f3663a735255ffc2a92eab2c4d93839e5fa2ad
X-GitHub-Login: fernsehmuell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/an/anker-powerconf-c200-linux-tools/package.nix

diff --git a/pkgs/by-name/an/anker-powerconf-c200-linux-tools/package.nix b/pkgs/by-name/an/anker-powerconf-c200-linux-tools/package.nix
new file mode 100644
index 000000000000..1d4842c4eaa8
--- /dev/null
+++ b/pkgs/by-name/an/anker-powerconf-c200-linux-tools/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "anker-powerconf-c200-linux-tools";
+  version = "0.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "erans";
+    repo = "anker-powerconf-c200-linux-tools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-txIVTbqxnFQ8GcJgxTp89Qc3U5CXkYolXCO4E1PXHHA=";
+  };
+
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"/bin
+    cp ./build/anker-powerconf-c200-linux-tools "$out"/bin
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Linux CLI tools for the Anker PowerConf C200 webcam";
+    mainProgram = "anker-powerconf-c200-linux-tools";
+    homepage = "https://github.com/erans/anker-powerconf-c200-linux-tools";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fernsehmuell ];
+    platforms = lib.platforms.linux;
+  };
+})
