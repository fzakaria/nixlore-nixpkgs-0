From: "Ethan Rooke" <ethan@roo.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zulip-term: fix meta.changelog.url
Date: Mon, 04 May 2026 15:24:41 +0000
Message-ID: <516547.patch.471011232ba1@nixpkgs.nixlore.dev>
In-Reply-To: <516547@nixpkgs.nixlore.dev>
References: <516547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516547/commits/471011232ba1724702f05ac3bada0e7e80e788b6
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the CHANGELOG url in meta.

Upstream has been stuck on 0.7.0 for 4 years so I just hardcoded the
changelog to version 0.7.0 instead of trying to do anything too clever.
This makes me question the value of this field for this particular
package but c'est la vie. I have reached out on their zulip channel
about cutting a new release so we'll see what happens with that.

See #514132
---
 pkgs/by-name/zu/zulip-term/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zu/zulip-term/package.nix b/pkgs/by-name/zu/zulip-term/package.nix
index 9ade5fb444d9..8c9437dd5c4e 100644
--- a/pkgs/by-name/zu/zulip-term/package.nix
+++ b/pkgs/by-name/zu/zulip-term/package.nix
@@ -27,7 +27,7 @@ let
 in
 with py.pkgs;
 
-buildPythonApplication rec {
+buildPythonApplication {
   pname = "zulip-term";
   version = "0.7.0-unstable-2026-02-10";
   pyproject = true;
@@ -97,7 +97,7 @@ buildPythonApplication rec {
   meta = {
     description = "Zulip's official terminal client";
     homepage = "https://github.com/zulip/zulip-terminal";
-    changelog = "https://github.com/zulip/zulip-terminal/releases/tag/${version}";
+    changelog = "https://github.com/zulip/zulip-terminal/releases/tag/0.7.0";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       dotlambda
