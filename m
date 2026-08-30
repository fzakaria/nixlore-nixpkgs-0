From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stave: init at 0.0.3
Date: Sun, 30 Aug 2026 10:20:13 +0000
Message-ID: <557961.patch.de70f5ad0d4e@nixpkgs.nixlore.dev>
In-Reply-To: <557961@nixpkgs.nixlore.dev>
References: <557961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557961/commits/de70f5ad0d4e19e8350630cbbbe211b02c7cf36a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to find compound attack paths that single-resource scanners
miss

https://github.com/sufield/stave
---
 pkgs/by-name/st/stave/package.nix | 50 +++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/st/stave/package.nix

diff --git a/pkgs/by-name/st/stave/package.nix b/pkgs/by-name/st/stave/package.nix
new file mode 100644
index 000000000000..16f9c4af704f
--- /dev/null
+++ b/pkgs/by-name/st/stave/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "stave";
+  version = "0.0.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sufield";
+    repo = "stave";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Lq3u5/M9jJl7KLWzu4LRsB1xTn9QjOB4SrlZoF3Ye40=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-X=github.com/sufield/stave/internal/version.Version=v${finalAttrs.version}"
+    "-X=github.com/sufield/stave/internal/version.Commit=${finalAttrs.src.rev}"
+    "-X=github.com/sufield/stave/internal/version.Date=1970-01-01T00:00:00Z"
+    "-X=github.com/sufield/stave/internal/version.BuiltBy=nixpkgs"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  checkFlags = [
+    "-skip=TestCapabilities_DefaultVersionFallback"
+  ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to find compound attack paths that single-resource scanners miss";
+    homepage = "https://github.com/sufield/stave";
+    changelog = "https://github.com/sufield/stave/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "stave";
+  };
+})
