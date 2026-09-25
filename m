From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librelane: relax ciel dependency pin to allow ciel 3.x
Date: Fri, 25 Sep 2026 06:19:47 +0000
Message-ID: <566725.patch.2612e970f240@nixpkgs.nixlore.dev>
In-Reply-To: <566725@nixpkgs.nixlore.dev>
References: <566725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566725/commits/2612e970f240faec50e11a83ef7f18d77c826045
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

librelane's pyproject.toml pins ciel>=2.3.1,<3, but the only ciel APIs
librelane actually uses (Family.by_name, get_ciel_home, fetch()) are
unchanged in ciel 3.0.0 -- verified against ciel's own 2.6.1...3.0.0
diff and librelane's call sites in container.py, flows/cli.py and
config/config.py. Needed to unblock the pdk-ciel 2.6.1 -> 3.0.0 update.

Assisted-by: Claude Code (Claude Sonnet 5)
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/by-name/li/librelane/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
index af33b7058d38..bcecb4b61386 100644
--- a/pkgs/by-name/li/librelane/package.nix
+++ b/pkgs/by-name/li/librelane/package.nix
@@ -44,6 +44,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "click"
+    # librelane pins ciel<3; only Family.by_name/get_ciel_home/fetch()
+    # (unchanged in ciel 3.0.0) are used, so the pin is safe to relax.
+    "ciel"
   ];
 
   dependencies = with python3Packages; [
