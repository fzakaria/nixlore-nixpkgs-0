From: "airRnot1106" <62370527+airRnot1106@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerfile-pin: init at 1.3.0
Date: Sat, 11 Apr 2026 09:41:30 +0000
Message-ID: <508918.patch.60ef0fef3a45@nixpkgs.nixlore.dev>
In-Reply-To: <508918@nixpkgs.nixlore.dev>
References: <508918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508918/commits/60ef0fef3a455fea406e132e8ab3a8bb80c19e79
X-GitHub-Login: airRnot1106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dockerfile-pin/package.nix | 56 ++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/do/dockerfile-pin/package.nix

diff --git a/pkgs/by-name/do/dockerfile-pin/package.nix b/pkgs/by-name/do/dockerfile-pin/package.nix
new file mode 100644
index 000000000000..6300d8438938
--- /dev/null
+++ b/pkgs/by-name/do/dockerfile-pin/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  docker-credential-helpers,
+  gitMinimal,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "dockerfile-pin";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "azu";
+    repo = "dockerfile-pin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vBBcLQ4ZgiLbUMuDvn8Um24yB9EknuUeU+sxMdg+qoc=";
+  };
+
+  vendorHash = "sha256-CgMFIYoM+nWiZ5NXtTlXHhrjzVYxoVg0YVpQq3LLrjI=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/azu/dockerfile-pin/cmd.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postFixup = ''
+    wrapProgram $out/bin/dockerfile-pin \
+      --prefix PATH : ${lib.makeBinPath [ docker-credential-helpers ]}
+  '';
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Add sha256 digests to Docker images in Dockerfiles, Compose, and GitHub Actions";
+    homepage = "https://github.com/azu/dockerfile-pin";
+    changelog = "https://github.com/azu/dockerfile-pin/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ airrnot ];
+    mainProgram = "dockerfile-pin";
+  };
+})
