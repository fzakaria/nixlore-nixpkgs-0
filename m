From: "Mario" <191101255+wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] castsponsorskip: init at 0.8.3
Date: Wed, 03 Jun 2026 22:16:26 +0000
Message-ID: <527757.patch.2f78c99890b2@nixpkgs.nixlore.dev>
In-Reply-To: <527757@nixpkgs.nixlore.dev>
References: <527757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527757/commits/2f78c99890b268c269955e91e0b6ef26644c9284
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/ca/castsponsorskip/package.nix | 39 +++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ca/castsponsorskip/package.nix

diff --git a/pkgs/by-name/ca/castsponsorskip/package.nix b/pkgs/by-name/ca/castsponsorskip/package.nix
new file mode 100644
index 000000000000..0635a3dfade5
--- /dev/null
+++ b/pkgs/by-name/ca/castsponsorskip/package.nix
@@ -0,0 +1,39 @@
+{
+  fetchFromGitHub,
+  buildGoModule,
+  lib,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "castsponsorskip";
+  version = "0.8.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gabe565";
+    repo = "CastSponsorSkip";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qPn753aSKlMdSEEN1QYuS3hDYtjL4Pm07mEKY1kI5Ak=";
+  };
+
+  vendorHash = "sha256-ph6rwr4FxuNpFF5DedsrMEnm28xR11bC7EcaNQJcyug=";
+
+  checkFlags =
+    let
+      skippedTests = [
+        "Test_completeCategories" # Requires network access
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  meta = {
+    description = "Skip YouTube sponsorships (and sometimes ads) on all local Google Cast devices";
+    homepage = "https://github.com/gabe565/CastSponsorSkip";
+    changelog = "https://github.com/gabe565/CastSponsorSkip/releases";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      wariuccio
+    ];
+  };
+})
