From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] playwright-cli: init at 0.1.0
Date: Fri, 13 Feb 2026 21:28:38 +0000
Message-ID: <490227.patch.2d0a7b2f055c@nixpkgs.nixlore.dev>
In-Reply-To: <490227@nixpkgs.nixlore.dev>
References: <490227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490227/commits/2d0a7b2f055ce0c78b2277c5eaad71ef9d2514f6
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/playwright-cli/package.nix | 34 ++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/pl/playwright-cli/package.nix

diff --git a/pkgs/by-name/pl/playwright-cli/package.nix b/pkgs/by-name/pl/playwright-cli/package.nix
new file mode 100644
index 000000000000..705ca40399da
--- /dev/null
+++ b/pkgs/by-name/pl/playwright-cli/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "playwright-cli";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "playwright-cli";
+    tag = "v${version}";
+    hash = "sha256-9LuLQ2klYz91rEkxNDwcx0lYgE6GPoTJkwgxI/4EHgg=";
+  };
+
+  npmDepsHash = "sha256-DvorQ40CCNQJNQdTPFyMBErFNicSWkNT/e6S8cfZlRA=";
+
+  dontNpmBuild = true;
+
+  passthru = {
+    # Newer upstream tags intentionally print a deprecation message and exit.
+    skipBulkUpdate = true;
+  };
+
+  meta = {
+    description = "Playwright CLI for browser automation";
+    homepage = "https://github.com/microsoft/playwright-cli";
+    changelog = "https://github.com/microsoft/playwright-cli/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    mainProgram = "playwright-cli";
+  };
+}
