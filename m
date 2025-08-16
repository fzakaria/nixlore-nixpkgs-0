From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orb: init at 0-unstable-2025-08-09
Date: Sat, 16 Aug 2025 06:00:26 +0000
Message-ID: <434150.patch.0bbb1520f030@nixpkgs.nixlore.dev>
In-Reply-To: <434150@nixpkgs.nixlore.dev>
References: <434150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434150/commits/0bbb1520f0309baf63d419a2343251b235efea74
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orb/package.nix | 48 +++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/or/orb/package.nix

diff --git a/pkgs/by-name/or/orb/package.nix b/pkgs/by-name/or/orb/package.nix
new file mode 100644
index 000000000000..c106b4d1b2e2
--- /dev/null
+++ b/pkgs/by-name/or/orb/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ncurses,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "orb";
+  version = "0-unstable-2025-08-09";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ayuzur";
+    repo = "orb";
+    rev = "d346d71aa56d8cb017f01add8b94b6c11fce83a5";
+    hash = "sha256-455vS/lUzcs6XGklF3yJC3mK0LVTcxQSfiaOQV5YxFA=";
+  };
+
+  strictDeps = true;
+
+  buildInputs = [ ncurses ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "gcc" "$CC"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D bin/orb --target-directory=$out/bin
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Exploding terminal orb timer";
+    homepage = "https://github.com/ayuzur/orb";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "orb";
+    platforms = lib.platforms.unix;
+  };
+})
