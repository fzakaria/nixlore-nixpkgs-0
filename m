From: "Clara Rostock" <clara@complexvector.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init: supmover at 2.5.1
Date: Fri, 19 Jun 2026 14:28:58 +0000
Message-ID: <533311.patch.84e5e98892d9@nixpkgs.nixlore.dev>
In-Reply-To: <533311@nixpkgs.nixlore.dev>
References: <533311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533311/commits/84e5e98892d938753528fea3a2f5fc96b36e8185
X-GitHub-Login: claraphyll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supmover/package.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/su/supmover/package.nix

diff --git a/pkgs/by-name/su/supmover/package.nix b/pkgs/by-name/su/supmover/package.nix
new file mode 100644
index 000000000000..db8721df5f3d
--- /dev/null
+++ b/pkgs/by-name/su/supmover/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  nix-update-script,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "supmover";
+  version = "2.5.1";
+
+  src = fetchFromGitHub {
+    owner = "MonoS";
+    repo = "SupMover";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AqxmCl3BH9+QpGyB/rMpuafhEDaIHHNy1gHOqlal1Fw=";
+  };
+
+  installPhase = ''
+    install -Dm755 supmover $out/bin/supmover
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/MonoS/SupMover";
+    description = "Shift timings and Screen Area of PGS/Sup subtitle";
+
+    license = with lib.licenses; [
+      agpl3Only
+    ];
+
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      claraphyll
+    ];
+
+    mainProgram = "supmover";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+})
