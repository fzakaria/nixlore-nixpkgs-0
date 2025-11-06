From: "shimun" <shimun@shimun.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdpdf: init at 3.1.0
Date: Thu, 06 Nov 2025 19:36:21 +0000
Message-ID: <459240.patch.3f620d03778a@nixpkgs.nixlore.dev>
In-Reply-To: <459240@nixpkgs.nixlore.dev>
References: <459240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459240/commits/3f620d03778a4742a9b6a4d9b8d2f9a4eb234b0f
X-GitHub-Login: shimunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdpdf/package.nix | 37 +++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/md/mdpdf/package.nix

diff --git a/pkgs/by-name/md/mdpdf/package.nix b/pkgs/by-name/md/mdpdf/package.nix
new file mode 100644
index 000000000000..ee7988f80cfc
--- /dev/null
+++ b/pkgs/by-name/md/mdpdf/package.nix
@@ -0,0 +1,37 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeWrapper,
+  lib,
+  chromium,
+}:
+buildNpmPackage rec {
+  pname = "mdpdf";
+
+  version = "3.1.0";
+
+  src = fetchFromGitHub {
+    owner = "elliotblackburn";
+    repo = "mdpdf";
+    tag = version;
+    sha256 = "sha256-g6sk4p88wEQ027e2UXnm+BQQXiawZrAc2hrAIpjX8As=";
+  };
+
+  npmDepsHash = "sha256-aoemlFrT7lsBFx3/odspzgqfsoD8Izd/UGn4ickqzFc=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  PUPPETEER_SKIP_DOWNLOAD = "true";
+
+  postInstall = ''
+    	wrapProgram "$out/bin/mdpdf" --set PUPPETEER_EXECUTABLE_PATH ${lib.escapeShellArg (lib.getExe chromium)}
+  '';
+
+  meta = {
+    description = "Markdown to PDF command line app with support for stylesheets";
+    homepage = "https://github.com/elliotblackburn/mdpdf";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.shimun ];
+    mainProgram = "mdpdf";
+  };
+}
