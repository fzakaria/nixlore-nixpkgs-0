From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cgt-calc: fix build on latest `uv`
Date: Sun, 01 Nov 2026 22:50:15 +0000
Message-ID: <581986.patch.46d2ba03078d@nixpkgs.nixlore.dev>
In-Reply-To: <581986@nixpkgs.nixlore.dev>
References: <581986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581986/commits/46d2ba03078d16770841b946ec167e2769b29198
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport https://github.com/cgt-calc/capital-gains-calculator/pull/830,
still no new release tag.

Previous: https://github.com/NixOS/nixpkgs/pull/541209

Note I also have draft work to just pull in the master branch:
- https://github.com/NixOS/nixpkgs/pull/551922
- https://github.com/NixOS/nixpkgs/compare/master...dwoffinden:cgt-calc?expand=1
---
 pkgs/by-name/cg/cgt-calc/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cg/cgt-calc/package.nix b/pkgs/by-name/cg/cgt-calc/package.nix
index 12dcbfb85240..372ca021bb44 100644
--- a/pkgs/by-name/cg/cgt-calc/package.nix
+++ b/pkgs/by-name/cg/cgt-calc/package.nix
@@ -21,10 +21,16 @@ python3Packages.buildPythonApplication (finalAttrs: {
   patches = [
     (fetchpatch {
       # https://github.com/cgt-calc/capital-gains-calculator/pull/781
-      name = "update uv-build requirement.patch";
+      name = "uv-build lt 0.12.patch";
       url = "https://github.com/cgt-calc/capital-gains-calculator/commit/0222eafdcf1911f3e2fd781697dc53311f529f62.patch";
       hash = "sha256-L8jgrdA9t3x8mdaLmAuW6vFhHCLGA+0gQ/8j9EcYKhE=";
     })
+    (fetchpatch {
+      # https://github.com/cgt-calc/capital-gains-calculator/pull/830
+      name = "uv-build lt 0.13.patch";
+      url = "https://github.com/cgt-calc/capital-gains-calculator/commit/414a64592187d9b4e91e2684a812e4f997e8fdc6.patch";
+      hash = "sha256-BItoAiF+tWok50hw3cCmyTeZ+x/iGp3fXDIlrnhOQis=";
+    })
   ];
 
   build-system = with python3Packages; [
