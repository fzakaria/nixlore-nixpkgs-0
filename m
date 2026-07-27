From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/48] python3Packages.vcs-versioning: enable structuredAttrs
Date: Mon, 27 Jul 2026 10:43:02 +0000
Message-ID: <546248.patch.ab9c86cd3f42@nixpkgs.nixlore.dev>
In-Reply-To: <546248@nixpkgs.nixlore.dev>
References: <546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546248/commits/ab9c86cd3f42bbaddab235701ee835144fde6fd0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vcs-versioning/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/vcs-versioning/default.nix b/pkgs/development/python-modules/vcs-versioning/default.nix
index 096da5eac421..27d0a2a399a9 100644
--- a/pkgs/development/python-modules/vcs-versioning/default.nix
+++ b/pkgs/development/python-modules/vcs-versioning/default.nix
@@ -50,6 +50,8 @@ buildPythonPackage (finalAttrs: {
 
   passthru.tests.pytest = vcs-versioning.overridePythonAttrs { doCheck = true; };
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://github.com/pypa/setuptools-scm/releases/tag/${finalAttrs.src.tag}";
     description = "The blessed package to manage your versions by scm tags";
