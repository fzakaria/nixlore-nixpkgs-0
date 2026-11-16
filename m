From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librelane: relax lln-libparse dependency
Date: Mon, 16 Nov 2026 12:39:47 +0000
Message-ID: <588993.patch.5306d8689766@nixpkgs.nixlore.dev>
In-Reply-To: <588993@nixpkgs.nixlore.dev>
References: <588993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588993/commits/5306d868976697cae6bb07017d2c1401e7e137b4
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lln-libparse versions follow the bundled yosys (0.56 -> 0.70); the
Python API librelane uses is unchanged.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/by-name/li/librelane/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
index dac04ed6516b..c3ad0138b6b7 100644
--- a/pkgs/by-name/li/librelane/package.nix
+++ b/pkgs/by-name/li/librelane/package.nix
@@ -48,6 +48,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "ciel"
     # yamlcore 0.1 only makes libyaml optional; CCoreLoader is unchanged.
     "yamlcore"
+    # lln-libparse versions follow yosys; the Python API is unchanged.
+    "lln-libparse"
   ];
 
   dependencies = with python3Packages; [
