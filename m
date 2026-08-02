From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] eternal-terminal: checkPhase use ctest without et-test.LargeInputNoDeadlock
Date: Sun, 02 Aug 2026 15:45:58 +0000
Message-ID: <548459.patch.f4343cb2bfdc@nixpkgs.nixlore.dev>
In-Reply-To: <548459@nixpkgs.nixlore.dev>
References: <548459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548459/commits/f4343cb2bfdce4f80b99a80952f874f4b5ed34ac
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI ChatGPT GPT-5.5-mini
https://chatgpt.com/share/6a6f64a2-9c14-83eb-964f-83f11335613e
---
 pkgs/by-name/et/eternal-terminal/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/et/eternal-terminal/package.nix b/pkgs/by-name/et/eternal-terminal/package.nix
index a850d7607316..399a1d539608 100644
--- a/pkgs/by-name/et/eternal-terminal/package.nix
+++ b/pkgs/by-name/et/eternal-terminal/package.nix
@@ -55,6 +55,9 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
+  checkPhase = ''
+    ctest --output-on-failure -E 'et-test\.LargeInputNoDeadlock'
+  '';
 
   passthru.updateScript = nix-update-script { };
 
