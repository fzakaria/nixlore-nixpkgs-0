From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-act-runner: init at 0.13.0
Date: Thu, 11 Jun 2026 10:41:12 +0000
Message-ID: <530693.patch.486069670130@nixpkgs.nixlore.dev>
In-Reply-To: <530693@nixpkgs.nixlore.dev>
References: <530693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530693/commits/486069670130e10aeabdd3b3b5c96336853a2ea0
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-act-runner/package.nix | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/gi/github-act-runner/package.nix

diff --git a/pkgs/by-name/gi/github-act-runner/package.nix b/pkgs/by-name/gi/github-act-runner/package.nix
new file mode 100644
index 000000000000..d1c1a04cc61c
--- /dev/null
+++ b/pkgs/by-name/gi/github-act-runner/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  nodejs_24,
+  gitMinimal,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "github-act-runner";
+  version = "0.13.0";
+
+  src = fetchFromGitHub {
+    owner = "ChristopherHX";
+    repo = "github-act-runner";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Bcpaw3tVCkpxMmjxKTxu1H3amlawbIS0UdH0+qWEv18=";
+  };
+
+  vendorHash = "sha256-JS+8A6/JiIctCFzZQl1GqfSGv5yZT64++0BgYC8sulE=";
+
+  ldflags = [
+    "-s"
+    "-X main.version=v${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/github-act-runner \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          nodejs_24
+          gitMinimal
+        ]
+      }
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Reverse-engineered self-hosted GitHub Actions runner (Go)";
+    homepage = "https://github.com/ChristopherHX/github-act-runner";
+    changelog = "https://github.com/ChristopherHX/github-act-runner/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ liberodark ];
+    platforms = lib.platforms.linux;
+    mainProgram = "github-act-runner";
+  };
+})
