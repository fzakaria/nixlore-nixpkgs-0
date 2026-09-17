From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caprine: switch source to bankjaneo fork, 2.61.0 -> 2.61.24
Date: Thu, 17 Sep 2026 01:55:22 +0000
Message-ID: <564076.patch.6ef0d380256f@nixpkgs.nixlore.dev>
In-Reply-To: <564076@nixpkgs.nixlore.dev>
References: <564076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564076/commits/6ef0d380256feb31ce9de73d5f749f89b930a082
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream sindresorhus/caprine has stalled: last release was January
2026, and Facebook's Messenger UI/login changes since then broke it
(293 open issues, mostly login and DOM-selector breakage). The
bankjaneo/caprine fork is actively maintained on top of the same
codebase and carries the fixes needed to keep working against current
Messenger, most recently released as v2.61.24.

Verified: builds and runs correctly, logs into Messenger successfully.

Changelog: https://github.com/bankjaneo/caprine/releases/tag/v2.61.24
Diff: https://github.com/bankjaneo/caprine/compare/v2.60.3...v2.61.24

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/ca/caprine/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/caprine/package.nix b/pkgs/by-name/ca/caprine/package.nix
index cd32fdc09816..ee77fb3ef853 100644
--- a/pkgs/by-name/ca/caprine/package.nix
+++ b/pkgs/by-name/ca/caprine/package.nix
@@ -11,18 +11,18 @@
 
 buildNpmPackage rec {
   pname = "caprine";
-  version = "2.61.0";
+  version = "2.61.24";
 
   src = fetchFromGitHub {
-    owner = "sindresorhus";
+    owner = "bankjaneo";
     repo = "caprine";
     rev = "v${version}";
-    hash = "sha256-hBGsqOqKMHNy2SNw1kHCQq1lPDd2S36L5pdKgD2O8FA=";
+    hash = "sha256-7iqB+gLphQzc53tS57ubH5c0gp/rZ6S2p7QTZ9oUx5c=";
   };
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
-  npmDepsHash = "sha256-FgOHuMMUX92VHF6hdznoi7bhO/27t6+l038kmpqjctQ=";
+  npmDepsHash = "sha256-n+GNKx1m7e7B+NHG5RSlWNzIiz98spoIqByUCj349I4=";
 
   nativeBuildInputs = [ copyDesktopItems ];
 
@@ -86,9 +86,9 @@ buildNpmPackage rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/sindresorhus/caprine/releases/tag/${src.rev}";
+    changelog = "https://github.com/bankjaneo/caprine/releases/tag/${src.rev}";
     description = "Elegant Facebook Messenger desktop app";
-    homepage = "https://github.com/sindresorhus/caprine";
+    homepage = "https://github.com/bankjaneo/caprine";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       khaneliman
