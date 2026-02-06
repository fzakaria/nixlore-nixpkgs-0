From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zeroshot: init at 5.4.0
Date: Fri, 06 Feb 2026 16:51:38 +0000
Message-ID: <487690.patch.6b562b7d7700@nixpkgs.nixlore.dev>
In-Reply-To: <487690@nixpkgs.nixlore.dev>
References: <487690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487690/commits/6b562b7d770008552af523de03b6b393fc56d29c
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeroshot/package.nix | 38 ++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ze/zeroshot/package.nix

diff --git a/pkgs/by-name/ze/zeroshot/package.nix b/pkgs/by-name/ze/zeroshot/package.nix
new file mode 100644
index 000000000000..e40ca38769c1
--- /dev/null
+++ b/pkgs/by-name/ze/zeroshot/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs_22,
+}:
+buildNpmPackage rec {
+  pname = "zeroshot";
+  version = "5.4.0";
+
+  src = fetchFromGitHub {
+    owner = "covibes";
+    repo = "zeroshot";
+    tag = "v${version}";
+    hash = "sha256-Q4k2s3lqdaKbSI7FdhztQl9ARFIk2aAK95QPp6RcjD0=";
+  };
+
+  npmDepsHash = "sha256-woleUHcwGRSn5+rNDWgbKMbbue8QryItWECn5IA5ErI=";
+
+  # Skip puppeteer's Chrome download during build
+  PUPPETEER_SKIP_DOWNLOAD = true;
+
+  # Package doesn't have a build script
+  dontNpmBuild = true;
+
+  nativeBuildInputs = [nodejs_22];
+  propagatedBuildInputs = [nodejs_22];
+
+  meta = {
+    description = "Multi-agent AI coding orchestration CLI that autonomously implements, reviews, tests, and verifies code changes";
+    homepage = "https://github.com/covibes/zeroshot";
+    changelog = "https://github.com/covibes/zeroshot/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [caniko];
+    mainProgram = "zeroshot";
+    platforms = lib.platforms.unix;
+  };
+}
