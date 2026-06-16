From: "Rebecca Turner" <rebeccat@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.git-revise: fix `meta.changelog`
Date: Tue, 16 Jun 2026 17:42:11 +0000
Message-ID: <532390.patch.7857fe928d52@nixpkgs.nixlore.dev>
In-Reply-To: <532390@nixpkgs.nixlore.dev>
References: <532390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532390/commits/7857fe928d52adb029a0f69023912c3f23ccf209
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `${version}` includes an `-unstable` suffix, so it didn't resolve in
the repo.

See:
- #514132
---
 pkgs/development/python-modules/git-revise/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/git-revise/default.nix b/pkgs/development/python-modules/git-revise/default.nix
index b7c099dd5b8b..afd01dcad68c 100644
--- a/pkgs/development/python-modules/git-revise/default.nix
+++ b/pkgs/development/python-modules/git-revise/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   meta = {
     description = "Efficiently update, split, and rearrange git commits";
     homepage = "https://github.com/mystor/git-revise";
-    changelog = "https://github.com/mystor/git-revise/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/mystor/git-revise/blob/main/CHANGELOG.md";
     license = lib.licenses.mit;
     mainProgram = "git-revise";
     maintainers = with lib.maintainers; [ _9999years ];
