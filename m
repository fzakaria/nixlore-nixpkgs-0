From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamMinimal27Packages.erlang: fix build failure from ignored DOC_TARGETS
Date: Wed, 27 May 2026 19:26:12 +0000
Message-ID: <524973.patch.36598bcf49a0@nixpkgs.nixlore.dev>
In-Reply-To: <524973@nixpkgs.nixlore.dev>
References: <524973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524973/commits/36598bcf49a0d9af3f6dd8d35487ffc84e9c5ac4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
(cherry picked from commit 8a6342311999d8d62c3ec7244baa7d139872eb4a)
---
 pkgs/development/interpreters/erlang/generic-builder.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index 646bf961f038..0e9e7f645289 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -114,6 +114,11 @@ stdenv.mkDerivation {
   # disksup requires a shell
   postPatch = ''
     substituteInPlace lib/os_mon/src/disksup.erl --replace-fail '"sh ' '"${runtimeShell} '
+  ''
+  # https://github.com/erlang/otp/issues/11151
+  + lib.optionalString (!wxSupport && major == "27") ''
+    substituteInPlace lib/wx/doc/Makefile \
+      --replace-fail $'ifneq ($(CAN_BUILD_DRIVER), true)\nDOC_TARGETS=\nendif\n' ""
   '';
 
   debugInfo = enableDebugInfo;
