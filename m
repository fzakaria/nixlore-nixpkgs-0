From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] nixos/tests/x11: add `-noreset` flag to nspawn X11 tests
Date: Thu, 29 Oct 2026 06:10:16 +0000
Message-ID: <580394.patch.0fa2336746ea@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/0fa2336746eafc8a394ce50c727cf1c0d456113c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works around X resetting itself when the only connection (from
wait_for_x()) disconnects[1].

With this change, `nixosTests.nixos-test-driver.nspawn-interactive`
seems way less flaky, I couldn't trigger the hanging test scenario
within 50 runs.

[1] More context: https://github.com/NixOS/nixpkgs/pull/578540#issuecomment-6593586095

Co-authored-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 nixos/tests/common/x11.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/common/x11.nix b/nixos/tests/common/x11.nix
index b5a8dee683a1..2082ff00e1c8 100644
--- a/nixos/tests/common/x11.nix
+++ b/nixos/tests/common/x11.nix
@@ -31,6 +31,12 @@ in
       displayManager.lightdm.extraConfig = ''
         logind-check-graphical = false
       '';
+
+      # `wait_for_x()` establishing a connection that is being teared down
+      # before having any other connection to X11 causes the X server to reset
+      # itself. This flag prevents that behavior.
+      # Context: https://github.com/NixOS/nixpkgs/pull/578540#issuecomment-6593586095
+      displayManager.xserverArgs = lib.mkAfter [ "-noreset" ];
     })
   ];
 
