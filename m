From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pspy: init at 1.2.1
Date: Wed, 08 Jul 2026 07:51:14 +0000
Message-ID: <539498.patch.ab0904cb1b49@nixpkgs.nixlore.dev>
In-Reply-To: <539498@nixpkgs.nixlore.dev>
References: <539498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539498/commits/ab0904cb1b4948d8d3e1cbf008de781d45dbdd37
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Monitor linux processes without root permissions

https://github.com/dominicbreuker/pspy
---
 pkgs/by-name/ps/pspy/package.nix | 44 ++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ps/pspy/package.nix

diff --git a/pkgs/by-name/ps/pspy/package.nix b/pkgs/by-name/ps/pspy/package.nix
new file mode 100644
index 000000000000..7a68a6b2611f
--- /dev/null
+++ b/pkgs/by-name/ps/pspy/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "pspy";
+  version = "1.2.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dominicbreuker";
+    repo = "pspy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7R4Tp0Q7wjAuTDukiehtRZOcTABr0YTnvrod9Jdwjok=";
+  };
+
+  vendorHash = "sha256-mgAsy2ufMDNpeCXG/cZ10zdmzFoGfcpCzPWIABnvJWU=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  ldflags = [
+    "-s"
+    "-X=main.version=${finalAttrs.version}"
+    "-X=main.commit=${finalAttrs.src.rev}"
+  ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Monitor linux processes without root permissions";
+    homepage = "https://github.com/dominicbreuker/pspy";
+    changelog = "https://github.com/dominicbreuker/pspy/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pspy";
+  };
+})
