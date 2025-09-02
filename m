From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyssh: init at 0.2.0
Date: Tue, 02 Sep 2025 16:40:50 +0000
Message-ID: <439626.patch.f509d54658e5@nixpkgs.nixlore.dev>
In-Reply-To: <439626@nixpkgs.nixlore.dev>
References: <439626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439626/commits/f509d54658e535bd8ec023a3c0285f7a11da4089
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyssh/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/la/lazyssh/package.nix

diff --git a/pkgs/by-name/la/lazyssh/package.nix b/pkgs/by-name/la/lazyssh/package.nix
new file mode 100644
index 000000000000..d4ad0f548efc
--- /dev/null
+++ b/pkgs/by-name/la/lazyssh/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "lazyssh";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "Adembc";
+    repo = "lazyssh";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0R/H+HaJ13dQhLbFgLAvv4MhXADT3UqWeyTgegKjFxM=";
+  };
+
+  vendorHash = "sha256-/RgjcAy2H9sWMWDA3QxMkT4LkzxvZqOZzKeR9u9bsH0=";
+
+  ldflags = [
+    "-X=main.version=${finalAttrs.version}"
+    "-X=main.gitCommit=v${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/cmd $out/bin/lazyssh
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal-based SSH manager";
+    homepage = "https://github.com/Adembc/lazyssh";
+    changelog = "https://github.com/Adembc/lazyssh/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "lazyssh";
+  };
+})
