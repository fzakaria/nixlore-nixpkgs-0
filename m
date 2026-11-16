From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librelane: relax yamlcore dependency
Date: Mon, 16 Nov 2026 16:36:12 +0000
Message-ID: <589088.patch.54076c834d50@nixpkgs.nixlore.dev>
In-Reply-To: <589088@nixpkgs.nixlore.dev>
References: <589088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589088/commits/54076c834d5090f34ca7a3268b5eedf4d3e5a18c
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yamlcore 0.1 only makes libyaml optional; CCoreLoader, which librelane
uses, is unchanged.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/by-name/li/librelane/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
index 7705d66101c5..dac04ed6516b 100644
--- a/pkgs/by-name/li/librelane/package.nix
+++ b/pkgs/by-name/li/librelane/package.nix
@@ -46,6 +46,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # librelane pins ciel<3; only Family.by_name/get_ciel_home/fetch()
     # (unchanged in ciel 3.0.0) are used, so the pin is safe to relax.
     "ciel"
+    # yamlcore 0.1 only makes libyaml optional; CCoreLoader is unchanged.
+    "yamlcore"
   ];
 
   dependencies = with python3Packages; [
