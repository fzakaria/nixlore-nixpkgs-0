From: "0x2B" <nhagan345@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jwtcat: init at 0-unstable-2022-10-15
Date: Mon, 09 Mar 2026 06:52:10 +0000
Message-ID: <498143.patch.58a2e2f971cf@nixpkgs.nixlore.dev>
In-Reply-To: <498143@nixpkgs.nixlore.dev>
References: <498143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498143/commits/58a2e2f971cf9ada3a4fbe5ffc8551ea413cbfe0
X-GitHub-Login: 0x2B-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jw/jwtcat/package.nix | 44 ++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/jw/jwtcat/package.nix

diff --git a/pkgs/by-name/jw/jwtcat/package.nix b/pkgs/by-name/jw/jwtcat/package.nix
new file mode 100644
index 000000000000..33bacfa9b013
--- /dev/null
+++ b/pkgs/by-name/jw/jwtcat/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "jwtcat";
+  version = "0-unstable-2022-10-15";
+  pyproject = false;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "aress31";
+    repo = "jwtcat";
+    rev = "f80f3d9352b82f0e7da504b2ee11f4a61f23c385";
+    hash = "sha256-pk0/Lzw4yUIXfLBX/0Xwaecio42MjLYUzECQ8xaH3vY=";
+  };
+
+  dependencies = with python3Packages; [
+    pyjwt
+    coloredlogs
+    tqdm
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 jwtcat.py $out/bin/jwtcat
+
+    runHook postInstall
+  '';
+
+  doCheck = false;
+
+  meta = {
+    description = "CPU-based JSON Web Token cracker and scanner";
+    homepage = "https://github.com/aress31/jwtcat";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ _0x2B ];
+    mainProgram = "jwtcat";
+  };
+}
