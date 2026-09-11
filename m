From: "brett" <20871604+brettinternet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hum: init at 0.9.1
Date: Fri, 11 Sep 2026 19:59:33 +0000
Message-ID: <562380.patch.bf1727641758@nixpkgs.nixlore.dev>
In-Reply-To: <562380@nixpkgs.nixlore.dev>
References: <562380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562380/commits/bf1727641758c9757953aacf7e4848f087c060f2
X-GitHub-Login: brettinternet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix |  5 ++++
 pkgs/by-name/hu/hum/package.nix | 44 +++++++++++++++++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/hu/hum/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4ff10f07d5cd..8ac7a1ea8f51 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4211,6 +4211,11 @@
     githubId = 523;
     name = "Brett Eisenberg";
   };
+  brettinternet = {
+    github = "brettinternet";
+    githubId = 20871604;
+    name = "Brett";
+  };
   brettlyons = {
     email = "blyons@fastmail.com";
     github = "brettlyons";
diff --git a/pkgs/by-name/hu/hum/package.nix b/pkgs/by-name/hu/hum/package.nix
new file mode 100644
index 000000000000..89610dbdf990
--- /dev/null
+++ b/pkgs/by-name/hu/hum/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "hum";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "brettinternet";
+    repo = "hum";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WTz8m5Q9FPXLhGcZx6EMay9LSMS+vmeifr0raHrXGAw=";
+  };
+
+  vendorHash = "sha256-LcjnSZjiTQm41Qv4dtvkbWJUr8EKkYK52nClRv02Alg=";
+
+  subPackages = [ "cmd/hum" ];
+
+  env.CGO_ENABLED = "0";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.buildVersion=${finalAttrs.version}"
+    "-X main.buildTime=1970-01-01T00:00:00Z"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "Process supervisor for development workflows and coding agents";
+    homepage = "https://github.com/brettinternet/hum";
+    changelog = "https://github.com/brettinternet/hum/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ brettinternet ];
+    mainProgram = "hum";
+  };
+})
