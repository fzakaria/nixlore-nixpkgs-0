From: "Gleb Peregud" <gleber.p@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silverbullet-cli: init at 2.6.1
Date: Fri, 17 Apr 2026 08:55:16 +0000
Message-ID: <510825.patch.670c53d92a15@nixpkgs.nixlore.dev>
In-Reply-To: <510825@nixpkgs.nixlore.dev>
References: <510825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510825/commits/670c53d92a157a0ae827331ba4072017550d12f6
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build from source using buildGoModule (cmd/cli subpackage of the
silverbullet monorepo). Version injected via ldflags.

Co-maintainers: aorith (maintains the main silverbullet package) and gleber.

Co-Authored-By: Claude Sonnet 4.6 <noreply@anthropic.com>
---
 pkgs/by-name/si/silverbullet-cli/package.nix | 48 ++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/si/silverbullet-cli/package.nix

diff --git a/pkgs/by-name/si/silverbullet-cli/package.nix b/pkgs/by-name/si/silverbullet-cli/package.nix
new file mode 100644
index 000000000000..4c76da2d8c11
--- /dev/null
+++ b/pkgs/by-name/si/silverbullet-cli/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  testers,
+}:
+buildGoModule (finalAttrs: {
+  pname = "silverbullet-cli";
+  version = "2.6.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "silverbulletmd";
+    repo = "silverbullet";
+    rev = finalAttrs.version;
+    hash = "sha256-vHRLOYsFsQjpDu3mlbJxWq+P07JnHdO54myFb2Rm18s=";
+  };
+
+  vendorHash = "sha256-SvMPyJbSVrj+lwXrNh2WEYNI41oqlzchFxCtXvIl4/4=";
+  subPackages = [ "cmd/cli" ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/silverbullet-cli
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "silverbullet-cli version";
+  };
+
+  meta = {
+    changelog = "https://github.com/silverbulletmd/silverbullet/blob/${finalAttrs.version}/website/CHANGELOG.md";
+    description = "CLI for SilverBullet, an open-source, self-hosted, offline-capable Personal Knowledge Management (PKM) web application";
+    homepage = "https://silverbullet.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      aorith
+      gleber
+    ];
+    mainProgram = "silverbullet-cli";
+  };
+})
