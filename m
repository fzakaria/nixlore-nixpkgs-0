From: "rootcoder007" <278967282+rootcoder007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] noqtis: init at 0.1.3
Date: Sat, 31 Oct 2026 11:54:28 +0000
Message-ID: <581383.patch.48a8e04aa846@nixpkgs.nixlore.dev>
In-Reply-To: <581383@nixpkgs.nixlore.dev>
References: <581383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581383/commits/48a8e04aa846a57035da4e86413443a9032fe6ab
X-GitHub-Login: rootcoder007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noqtis/package.nix | 52 ++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/no/noqtis/package.nix

diff --git a/pkgs/by-name/no/noqtis/package.nix b/pkgs/by-name/no/noqtis/package.nix
new file mode 100644
index 000000000000..67bdbf657a10
--- /dev/null
+++ b/pkgs/by-name/no/noqtis/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "noqtis";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "rootcoder007";
+    repo = "noqtis";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9FmT+llPATTc7M8ilUxMfWtwUhniwLOOl3XNv9EE9yw=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "NQSHARED" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "NQWERROR" false)
+    (lib.cmakeBool "NQOSSL" false)
+  ];
+
+  doCheck = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Post-quantum signing, KEMs and sealed input records in C11";
+    homepage = "https://github.com/rootcoder007/noqtis";
+    changelog = "https://github.com/rootcoder007/noqtis/blob/v${finalAttrs.version}/NEWS.md";
+    license = with lib.licenses; [
+      asl20
+      llvm-exception
+    ];
+    maintainers = with lib.maintainers; [ rootcoder007 ];
+    mainProgram = "noqtis";
+    platforms = lib.platforms.unix;
+  };
+})
