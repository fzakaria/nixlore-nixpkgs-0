From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamedig: init at 5.3.3-unstable-2026-11-16
Date: Thu, 04 Dec 2025 16:29:30 +0000
Message-ID: <467867.patch.8020e663a509@nixpkgs.nixlore.dev>
In-Reply-To: <467867@nixpkgs.nixlore.dev>
References: <467867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467867/commits/8020e663a5097052a7f283f12ee1e806b3043957
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamedig/package.nix | 31 +++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ga/gamedig/package.nix

diff --git a/pkgs/by-name/ga/gamedig/package.nix b/pkgs/by-name/ga/gamedig/package.nix
new file mode 100644
index 000000000000..692558458042
--- /dev/null
+++ b/pkgs/by-name/ga/gamedig/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "gamedig";
+  version = "5.3.3-unstable-2026-11-16";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gamedig";
+    repo = "node-gamedig";
+    rev = "22e455f393583c44e977e07d4a1d368bf50d3413";
+    hash = "sha256-dbpiaSx0iZyjiJ9pLOjIgKEVXsUcmHxr0kp0V0TZMrQ=";
+  };
+
+  npmDepsHash = "sha256-lW3VbOqn247AT4xTHswU/p3smphjVkWtldPQikR4M04=";
+
+  meta = {
+    changelog = "https://github.com/gamedig/node-gamedig/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    description = "Open Source Libraries for Game Server Queries";
+    homepage = "https://gamedig.github.io";
+    downloadPage = "https://github.com/gamedig/node-gamedig";
+    license = lib.licenses.mit;
+    mainProgram = "gamedig";
+    maintainers = [ lib.maintainers.rhoriguchi ];
+  };
+})
