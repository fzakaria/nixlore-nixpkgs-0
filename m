From: "Yannik Tausch" <dev@ytausch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octo-sts: init at 0.12.0
Date: Wed, 23 Sep 2026 15:32:23 +0000
Message-ID: <566237.patch.4a9de65111d7@nixpkgs.nixlore.dev>
In-Reply-To: <566237@nixpkgs.nixlore.dev>
References: <566237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566237/commits/4a9de65111d7da93305cf2d3dec081641e8a4471
X-GitHub-Login: ytausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/oc/octo-sts/package.nix | 56 ++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/oc/octo-sts/package.nix

diff --git a/pkgs/by-name/oc/octo-sts/package.nix b/pkgs/by-name/oc/octo-sts/package.nix
new file mode 100644
index 000000000000..44a546462366
--- /dev/null
+++ b/pkgs/by-name/oc/octo-sts/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "octo-sts";
+  version = "0.12.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "octo-sts";
+    repo = "app";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qYLOxZ6hwsI59Brhfajhb2UOpzv4AG9v+gDxLRDrxNA=";
+  };
+
+  vendorHash = "sha256-RQe4gC77C3pZvV9/YeiXIVYAq9SFbLay6mwqK6BudzM=";
+
+  # Upstream publishes container images for these two components.
+  subPackages = [
+    "cmd/app"
+    "cmd/webhook"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  preCheck = ''
+    # unset to run all tests
+    unset subPackages
+  '';
+
+  # Requires network access to fetch OIDC discovery documents
+  checkFlags = [ "-skip=^TestCompile$" ];
+
+  __darwinAllowLocalNetworking = true;
+
+  postInstall = ''
+    mv $out/bin/app $out/bin/octo-sts
+    mv $out/bin/webhook $out/bin/octo-sts-webhook
+  '';
+
+  meta = {
+    description = "GitHub App that acts like a Security Token Service (STS) for the GitHub API";
+    homepage = "https://github.com/octo-sts/app";
+    changelog = "https://github.com/octo-sts/app/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ytausch ];
+    mainProgram = "octo-sts";
+  };
+})
