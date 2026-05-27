From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-pages: init at 0.9.0
Date: Wed, 27 May 2026 07:43:32 +0000
Message-ID: <524717.patch.b2d374cf33e6@nixpkgs.nixlore.dev>
In-Reply-To: <524717@nixpkgs.nixlore.dev>
References: <524717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524717/commits/b2d374cf33e60bf2bd3110ec606a27ae04a43ce8
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-pages/package.nix | 45 +++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-pages/package.nix

diff --git a/pkgs/by-name/gi/git-pages/package.nix b/pkgs/by-name/gi/git-pages/package.nix
new file mode 100644
index 000000000000..6a09f5364b6f
--- /dev/null
+++ b/pkgs/by-name/gi/git-pages/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "git-pages";
+  version = "0.9.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "git-pages";
+    repo = "git-pages";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yuOiA8TmLV5RQ7rmhH0Ac/6gN1t6wgyUkvMOJqEMV4U=";
+  };
+
+  subPackages = [ "." ];
+
+  vendorHash = "sha256-NNIkzgRki2rtCVUnnhT44rEBcMZYiJPmsXySpxiHYR0=";
+
+  ldflags = [
+    "-s"
+    "-X main.versionOverride=${finalAttrs.src.tag}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Scalable static site server for Git forges (like GitHub Pages or Netlify";
+    homepage = "https://codeberg.org/git-pages/git-pages";
+    changelog = "https://codeberg.org/git-pages/git-pages/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd0;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "git-pages";
+  };
+})
