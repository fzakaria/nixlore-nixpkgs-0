From: "Oscar Love" <olabradalove@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] readwise-cli: init at 0.5.5
Date: Fri, 10 Apr 2026 17:08:12 +0000
Message-ID: <508682.patch.b2aa89122ab2@nixpkgs.nixlore.dev>
In-Reply-To: <508682@nixpkgs.nixlore.dev>
References: <508682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508682/commits/b2aa89122ab28d88a93a5ea7c1cae7d4051b301e
X-GitHub-Login: o-love
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readwise-cli/package.nix | 29 ++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/re/readwise-cli/package.nix

diff --git a/pkgs/by-name/re/readwise-cli/package.nix b/pkgs/by-name/re/readwise-cli/package.nix
new file mode 100644
index 000000000000..66f9aeae7a4a
--- /dev/null
+++ b/pkgs/by-name/re/readwise-cli/package.nix
@@ -0,0 +1,29 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildNpmPackage {
+  pname = "readwise-cli";
+  version = "0.5.5";
+
+  src = fetchFromGitHub {
+    owner = "readwiseio";
+    repo = "readwise-cli";
+    rev = "v0.5.5";
+    hash = "sha256-oPyhsKyaZRogn5y1JIJH0js0yrk5E298QEpIC9/4xXc=";
+  };
+
+  npmDepsHash = "sha256-eupjqOEE77pNzY9DBJdYdDraJtUVhbojaG/QCW+m+jw=";
+
+  meta = {
+    description = "Command-line interface for Readwise and Reader";
+    homepage = "https://github.com/readwiseio/readwise-cli";
+    mainProgram = "readwise";
+    # No LICENSE file in the upstream repository
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ o-love ];
+    platforms = lib.platforms.all;
+  };
+}
