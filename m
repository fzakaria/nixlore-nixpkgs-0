From: "Onni Hakala" <onni@flaky.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/rosenpass: add openssh to gen-keys runtimeInputs
Date: Mon, 28 Sep 2026 20:26:41 +0000
Message-ID: <568007.patch.128b34d4e624@nixpkgs.nixlore.dev>
In-Reply-To: <568007@nixpkgs.nixlore.dev>
References: <568007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568007/commits/128b34d4e6240ef2b3204b768f60813318569505
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gen-keys runs ssh and scp, which only worked because openssh happened
to be on the interactive nodes' system PATH.

Claude-Session: https://claude.ai/code/session_01NFjjzzesiZ517TYSeSM533
Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/rosenpass.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/rosenpass.nix b/nixos/tests/rosenpass.nix
index f05b7ea17ef1..af40a81d68ed 100644
--- a/nixos/tests/rosenpass.nix
+++ b/nixos/tests/rosenpass.nix
@@ -175,7 +175,10 @@ in
         environment.systemPackages = [
           (pkgs.writeShellApplication {
             name = "gen-keys";
-            runtimeInputs = [ pkgs.rosenpass ];
+            runtimeInputs = [
+              pkgs.rosenpass
+              pkgs.openssh
+            ];
             text = ''
               HOST="$(hostname)"
               if [ "$HOST" == "server" ]
