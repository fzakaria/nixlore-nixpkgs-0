From: "RumBugen" <vladislavwanner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-flow-next: init at 2.1.0
Date: Thu, 19 Nov 2026 09:18:14 +0000
Message-ID: <590296.patch.6dc391350b12@nixpkgs.nixlore.dev>
In-Reply-To: <590296@nixpkgs.nixlore.dev>
References: <590296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590296/commits/6dc391350b12f640a4cc65147d3d4bbc6f3060ea
X-GitHub-Login: RumBugen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-flow-next/package.nix | 43 +++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-flow-next/package.nix

diff --git a/pkgs/by-name/gi/git-flow-next/package.nix b/pkgs/by-name/gi/git-flow-next/package.nix
new file mode 100644
index 000000000000..b6cfd242114a
--- /dev/null
+++ b/pkgs/by-name/gi/git-flow-next/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  gitMinimal,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "git-flow-next";
+  version = "2.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gittower";
+    repo = "git-flow-next";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hLvUHSXGDLYMQylh74qTKuOQetQR8fNaoh7sjceNyEg=";
+  };
+
+  vendorHash = "sha256-AsyF7Z/XRpkBNBWULxf3rLfx0/2jCSBAbDFhESFMuPA=";
+  subPackages = [ "." ];
+
+  postInstall = ''
+    mv $out/bin/git-flow-next $out/bin/git-flow
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ gitMinimal ];
+  installCheckPhase = ''
+    runHook preInstallCheck
+    PATH="$out/bin:$PATH" git flow version | grep -F '${finalAttrs.version}'
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Go reimplementation of git-flow compatible with git-flow and git-flow-avh";
+    homepage = "https://github.com/gittower/git-flow-next";
+    license = lib.licenses.bsd2;
+    mainProgram = "git-flow";
+    maintainers = [ lib.maintainers.RumBugen ];
+  };
+})
