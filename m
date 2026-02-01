From: "Luana" <luana@luana.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yaiiu-immich-proxy: init at 0.1.0
Date: Sun, 01 Feb 2026 17:51:43 +0000
Message-ID: <485983.patch.1d55f361fc21@nixpkgs.nixlore.dev>
In-Reply-To: <485983@nixpkgs.nixlore.dev>
References: <485983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485983/commits/1d55f361fc2143c9bde3b485a076db5e4964768b
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ya/yaiiu-immich-proxy/package.nix | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ya/yaiiu-immich-proxy/package.nix

diff --git a/pkgs/by-name/ya/yaiiu-immich-proxy/package.nix b/pkgs/by-name/ya/yaiiu-immich-proxy/package.nix
new file mode 100644
index 000000000000..5f70269a3a02
--- /dev/null
+++ b/pkgs/by-name/ya/yaiiu-immich-proxy/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "yaiiu-immich-proxy";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "FawenYo";
+    repo = "YAIIU";
+    tag = "v${version}";
+    hash = "sha256-uVOSszp2oKtzFCGb9nWdLPqucWavM9dcg6Ba7HR8NfQ=";
+  };
+
+  sourceRoot = "${src.name}/immich-proxy";
+
+  vendorHash = null;
+
+  postFixup = ''
+    mv $out/bin/immich-proxy $out/bin/yaiiu-immich-proxy
+  '';
+
+  meta = {
+    homepage = "https://github.com/FawenYo/YAIIU/tree/main/immich-proxy";
+    description = "A proxy server that sits between iOS background upload extension and Immich server, handling conversion to the format required by Immich API.";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.luNeder ];
+    mainProgram = "yaiiu-immich-proxy";
+  };
+}
