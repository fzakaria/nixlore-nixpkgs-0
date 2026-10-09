From: "neo" <emindemir1541@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fdroidpublisher: init at 1.0
Date: Fri, 09 Oct 2026 11:57:06 +0000
Message-ID: <572100.patch.58ac30d8fd0e@nixpkgs.nixlore.dev>
In-Reply-To: <572100@nixpkgs.nixlore.dev>
References: <572100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572100/commits/58ac30d8fd0e34f28c3b1aa4bd33f4307e616a03
X-GitHub-Login: by-architect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fd/fdroidpublisher/package.nix | 50 +++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/fd/fdroidpublisher/package.nix

diff --git a/pkgs/by-name/fd/fdroidpublisher/package.nix b/pkgs/by-name/fd/fdroidpublisher/package.nix
new file mode 100644
index 000000000000..d5423c6296c4
--- /dev/null
+++ b/pkgs/by-name/fd/fdroidpublisher/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  nix-update-script,
+  bash,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "fdroidpublisher";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "by-architect";
+    repo = "FdroidPublisher";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qLgSl6SLL31g5G0HObOxfYZGy1zPkENoJVmUtWF7lZ0=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontConfigure = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    export DESTDIR= PREFIX=$out
+    install -Dm755 fdroidPublisher "$DESTDIR$PREFIX/bin/fdroidPublisher"
+
+    runHook postInstall
+  '';
+
+  buildInputs = [
+    bash
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Make publishing easier to fdroid";
+    homepage = "https://github.com/by-architect/FdroidPublisher";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ by-architect ];
+    mainProgram = "fdroidPublisher";
+    platforms = lib.platforms.unix;
+  };
+})
