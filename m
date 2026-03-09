From: "Alin Andrei Balasa" <alin.andrei.balasa@blsalin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ticket: init at 0.3.2
Date: Mon, 09 Mar 2026 19:15:35 +0000
Message-ID: <498315.patch.57f283059cbd@nixpkgs.nixlore.dev>
In-Reply-To: <498315@nixpkgs.nixlore.dev>
References: <498315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498315/commits/57f283059cbd972056acd6ca6294185ff3d88b27
X-GitHub-Login: BLSAlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  6 +++
 pkgs/by-name/ti/ticket/package.nix | 76 ++++++++++++++++++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/ti/ticket/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1150fe4a12ab..bb0970bfef87 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3617,6 +3617,12 @@
     githubId = 535135;
     name = "Brennon Loveless";
   };
+  blsalin = {
+    name = "Alin Andrei Balasa";
+    email = "alin.andrei.balasa@blsalin.dev";
+    github = "blsalin";
+    githubId = 39619013;
+  };
   Blu3 = {
     name = "Blu3";
     email = "Blu3SoulsIT@gmail.com";
diff --git a/pkgs/by-name/ti/ticket/package.nix b/pkgs/by-name/ti/ticket/package.nix
new file mode 100644
index 000000000000..a1c9ce1dd022
--- /dev/null
+++ b/pkgs/by-name/ti/ticket/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  nix-update-script,
+  bash,
+  coreutils,
+  findutils,
+  gawk,
+  gnugrep,
+  gnused,
+  ripgrep,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ticket";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "wedow";
+    repo = "ticket";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-orxqAwJBL+LHe+I9M+djYGa/yfvH67HdR/VVy8fdg90=";
+  };
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ticket $out/bin/ticket
+    ln -s $out/bin/ticket $out/bin/tk
+
+    wrapProgram $out/bin/ticket \
+      --set PATH "${
+        lib.makeBinPath [
+          bash
+          coreutils
+          findutils
+          gawk
+          gnugrep
+          gnused
+          ripgrep
+        ]
+      }"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/tk help | grep -q "minimal ticket system"
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Git-backed issue tracker for AI agents with dependency tracking";
+    homepage = "https://github.com/wedow/ticket";
+    changelog = "https://github.com/wedow/ticket/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      blsalin
+    ];
+    mainProgram = "tk";
+  };
+})
