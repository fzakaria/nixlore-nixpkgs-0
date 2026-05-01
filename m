From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <kristoffer.plagborgbak.soerensen@beumer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pindock: init at 1.1.3
Date: Fri, 01 May 2026 13:48:13 +0000
Message-ID: <515483.patch.fd3ee29fdffd@nixpkgs.nixlore.dev>
In-Reply-To: <515483@nixpkgs.nixlore.dev>
References: <515483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515483/commits/fd3ee29fdffda2c26442d4f5bd071984f707aa66
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pindock/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/pi/pindock/package.nix

diff --git a/pkgs/by-name/pi/pindock/package.nix b/pkgs/by-name/pi/pindock/package.nix
new file mode 100644
index 000000000000..7c685c3c2edc
--- /dev/null
+++ b/pkgs/by-name/pi/pindock/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "pindock";
+  version = "1.1.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "deadnews";
+    repo = "pindock";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-abjBvOubNBCrfR3J5JyIsH5qEaURhDfz+ckrESL+DfE=";
+  };
+
+  vendorHash = "sha256-HybznkCWimCsx2vupaerph4Uvbi+ybYOhuw+Q9Xq27E=";
+
+  ldflags = [
+    "-s"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Pin and update Docker image digests in Dockerfiles and compose files";
+    homepage = "https://github.com/deadnews/pindock";
+    changelog = "https://github.com/deadnews/pindock/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "pindock";
+  };
+})
