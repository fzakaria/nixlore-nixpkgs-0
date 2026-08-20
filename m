From: "Abhishek Kumar" <abhi.kr.2100@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fx-sh: init at 0.0.16
Date: Thu, 20 Aug 2026 14:22:04 +0000
Message-ID: <554712.patch.6fb5ec6d6c84@nixpkgs.nixlore.dev>
In-Reply-To: <554712@nixpkgs.nixlore.dev>
References: <554712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554712/commits/6fb5ec6d6c84c3f81b342ca010e469c9fc1722a6
X-GitHub-Login: abhi-kr-2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unix like coding agent

https://github.com/vercel-labs/fx
---
 pkgs/by-name/fx/fx-sh/package.nix | 41 +++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/fx/fx-sh/package.nix

diff --git a/pkgs/by-name/fx/fx-sh/package.nix b/pkgs/by-name/fx/fx-sh/package.nix
new file mode 100644
index 000000000000..462b7bbca24f
--- /dev/null
+++ b/pkgs/by-name/fx/fx-sh/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  zig_0_17,
+}:
+
+let
+  zig = zig_0_17;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fx-sh";
+  version = "0.0.16";
+
+  src = fetchFromGitHub {
+    owner = "vercel-labs";
+    repo = "fx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zAvoaadFqjLEsXQt9GyU0ziHaW6wMh2JRCR2PSB1AZU=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ zig ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Unix like coding agent";
+    homepage = "https://github.com/vercel-labs/fx";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      abhi-kr-2100
+      amadejkastelic
+    ];
+    mainProgram = "fx";
+    platforms = lib.platforms.all;
+  };
+})
