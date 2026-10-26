From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libparse-python: fix pythonMetadataCheckPhase failure
Date: Mon, 26 Oct 2026 12:06:11 +0000
Message-ID: <579195.patch.772472ba9e68@nixpkgs.nixlore.dev>
In-Reply-To: <579195@nixpkgs.nixlore.dev>
References: <579195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579195/commits/772472ba9e6848f461e02a7ce662128473932c56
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
