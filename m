From: "DanConwayDev" <DanConwayDev@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] ngit: disable terminal colours during checks
Date: Fri, 18 Sep 2026 15:07:48 +0000
Message-ID: <564621.patch.b704e44eb4b1@nixpkgs.nixlore.dev>
In-Reply-To: <564621@nixpkgs.nixlore.dev>
References: <564621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564621/commits/b704e44eb4b10a6a14c5d5cb6c505508f5f43ba9
X-GitHub-Login: DanConwayDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI plan and projection tests search human-rendered output for contiguous
plain text. ANSI styling splits those strings when colour output is enabled,
causing five assertions to fail in the Linux package review.

Set CLICOLOR and CLICOLOR_FORCE to zero before checks so terminal detection
and forced styling cannot affect the text assertions. Keep all tests enabled
and leave the installed program's colour behaviour unchanged.

Validation: a focused probe using the released console 0.16.6 dependency
reproduces the step/log substring failure with forced colours and passes with
these settings. Nix formatting, evaluation, instantiation and diff checks
pass. Full package tests remain for the multi-platform review rerun.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ng/ngit/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ng/ngit/package.nix b/pkgs/by-name/ng/ngit/package.nix
index 3959b2c04fc1..5b66cced0c5f 100644
--- a/pkgs/by-name/ng/ngit/package.nix
+++ b/pkgs/by-name/ng/ngit/package.nix
@@ -90,6 +90,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # debug builds. Match upstream CI so the account integration tests use it.
   checkType = "debug";
 
+  preCheck = ''
+    # CI rendering tests assert plain text, even when the builder has a terminal.
+    export CLICOLOR=0
+    export CLICOLOR_FORCE=0
+  '';
+
   postInstall = lib.optionalString stdenv.hostPlatform.isUnix ''
     wrapProgram "$out/bin/ngit" \
       --prefix PATH : ${lib.makeBinPath [ git ]} \
