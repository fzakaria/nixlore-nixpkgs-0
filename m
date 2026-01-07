From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyworktree: init at 1.17.0
Date: Wed, 07 Jan 2026 07:39:44 +0000
Message-ID: <477660.patch.55858c8b704d@nixpkgs.nixlore.dev>
In-Reply-To: <477660@nixpkgs.nixlore.dev>
References: <477660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477660/commits/55858c8b704db4cbae16406c8a319c359ac02873
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vincent Demeester <vincent@sbr.pm>
---
 pkgs/by-name/la/lazyworktree/package.nix | 55 ++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/la/lazyworktree/package.nix

diff --git a/pkgs/by-name/la/lazyworktree/package.nix b/pkgs/by-name/la/lazyworktree/package.nix
new file mode 100644
index 000000000000..347e2876237a
--- /dev/null
+++ b/pkgs/by-name/la/lazyworktree/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "lazyworktree";
+  version = "1.17.0";
+
+  src = fetchFromGitHub {
+    owner = "chmouel";
+    repo = "lazyworktree";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5e/GnGpNCK/Tqs71UKei2sbnQ5c3MRuNod3VTNodKGM=";
+  };
+
+  vendorHash = "sha256-6TVCpD7xKN7giFhZXInKkohoML+usnzAJ5+4yDBjzJA=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # Tests require git and are integration tests
+  doCheck = false;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    install -Dm444 shell/functions.shell -t $out/share/lazyworktree
+    installManPage lazyworktree.1
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "BubbleTea-based Terminal User Interface for efficient Git worktree management";
+    homepage = "https://github.com/chmouel/lazyworktree";
+    changelog = "https://github.com/chmouel/lazyworktree/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      chmouel
+      vdemeester
+    ];
+    mainProgram = "lazyworktree";
+  };
+})
