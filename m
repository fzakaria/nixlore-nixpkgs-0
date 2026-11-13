From: "xyven1" <git@xyven.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mezura: init at 3.4.0
Date: Fri, 13 Nov 2026 06:31:48 +0000
Message-ID: <587531.patch.086e80ae1ecc@nixpkgs.nixlore.dev>
In-Reply-To: <587531@nixpkgs.nixlore.dev>
References: <587531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587531/commits/086e80ae1ecc7777280317d2c86edbdd788a3809
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/me/mezura/package.nix | 54 ++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/me/mezura/package.nix

diff --git a/pkgs/by-name/me/mezura/package.nix b/pkgs/by-name/me/mezura/package.nix
new file mode 100644
index 000000000000..b4c961a3ca21
--- /dev/null
+++ b/pkgs/by-name/me/mezura/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  gitMinimal,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mezura";
+  version = "3.4.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "subamanis";
+    repo = "mezura";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-80F+sFN93SQWWWHxAKVnJYHxwILJ3tLAPScAL+PPf5M=";
+  };
+
+  cargoHash = "sha256-xh4C2q6jPD1SwSIpFLpXdTJG19B/Vmd1bZF9kKBq+B8=";
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  # Tests confine project lookups to TMPDIR, which must not contain the
+  # source tree. Several tests also inspect the project's own git repository.
+  preCheck = ''
+    export TMPDIR=$(mktemp -d)
+    export HOME=$TMPDIR
+    git init --quiet
+    git add --all
+    git -c user.name=nixbld -c user.email=nixbld@localhost commit --quiet --message init
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast line counter that tracks how code metrics change between runs and git revisions";
+    homepage = "https://github.com/subamanis/mezura";
+    changelog = "https://github.com/subamanis/mezura/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ xyven1 ];
+    mainProgram = "mezura";
+  };
+})
