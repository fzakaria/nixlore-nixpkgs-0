From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libparse-python: fix pythonMetadataCheckPhase failure
Date: Wed, 12 Aug 2026 11:17:23 +0000
Message-ID: <551828.patch.c2cab2f146dd@nixpkgs.nixlore.dev>
In-Reply-To: <551828@nixpkgs.nixlore.dev>
References: <551828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551828/commits/c2cab2f146dd8fc793072ca52f049a768993869d
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream distributes this as "lln_libparse", not "libparse-python",
so the metadata check never matches. Disable it.

Assisted-by: Claude Code (Claude Sonnet 5, claude-sonnet-5)
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/development/python-modules/libparse-python/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/libparse-python/package.nix b/pkgs/development/python-modules/libparse-python/package.nix
index e2d972e1edb7..b4265849ac98 100644
--- a/pkgs/development/python-modules/libparse-python/package.nix
+++ b/pkgs/development/python-modules/libparse-python/package.nix
@@ -39,6 +39,9 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "libparse" ];
 
+  # Upstream ships this as "lln_libparse", not "libparse-python".
+  dontCheckPythonMetadata = true;
+
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
