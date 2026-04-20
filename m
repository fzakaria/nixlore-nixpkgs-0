From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] nixos/benchexec: fix `machine` usage deprecation
Date: Mon, 20 Apr 2026 20:15:50 +0000
Message-ID: <511859.patch.884b0970ff60@nixpkgs.nixlore.dev>
In-Reply-To: <511859@nixpkgs.nixlore.dev>
References: <511859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511859/commits/884b0970ff60b31a16963d2507fce981d786e378
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test was broken before this change, test script is still buildable
though.
---
 nixos/tests/benchexec.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/benchexec.nix b/nixos/tests/benchexec.nix
index 40b6575ad428..2875588efdf2 100644
--- a/nixos/tests/benchexec.nix
+++ b/nixos/tests/benchexec.nix
@@ -32,7 +32,7 @@ in
     in
     ''
       start_all()
-      machine.wait_for_unit("multi-user.target")
+      benchexec.wait_for_unit("multi-user.target")
       benchexec.succeed(''''\
           systemd-run \
             --property='StandardOutput=file:${stdout}' \
