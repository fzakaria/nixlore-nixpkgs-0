From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skewrun: init at 1.1.1
Date: Sat, 04 Jul 2026 22:09:54 +0000
Message-ID: <538507.patch.0420746c7f45@nixpkgs.nixlore.dev>
In-Reply-To: <538507@nixpkgs.nixlore.dev>
References: <538507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538507/commits/0420746c7f457309570946f6803c0fc4e57fdfe2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Active Directory time discovery toolkit

https://github.com/JVBotelho/skewrun
---
 pkgs/by-name/sk/skewrun/package.nix | 48 +++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/sk/skewrun/package.nix

diff --git a/pkgs/by-name/sk/skewrun/package.nix b/pkgs/by-name/sk/skewrun/package.nix
new file mode 100644
index 000000000000..79966fa1ceb9
--- /dev/null
+++ b/pkgs/by-name/sk/skewrun/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  libfaketime,
+  makeBinaryWrapper,
+  nix-update-script,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "skewrun";
+  version = "1.1.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "JVBotelho";
+    repo = "skewrun";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-C4LF2am3gnQb+k9cdfB2xcszZ5imRBwz0ldP0gjfXRs=";
+  };
+
+  cargoHash = "sha256-hGJvirVLtP1ondLxJuyfiV7Y0+pGt8Pu3lzLAhRYtoo=";
+
+  buildInputs = [
+    libfaketime
+    makeBinaryWrapper
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/skewrun --prefix PATH : "${
+      lib.makeBinPath [
+        libfaketime
+      ]
+    }"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Active Directory time discovery toolkit";
+    homepage = "https://github.com/JVBotelho/skewrun";
+    changelog = "https://github.com/JVBotelho/skewrun/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "skewrun";
+  };
+})
