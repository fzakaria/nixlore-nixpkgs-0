From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] nixos/tests/radicle-ci-broker: enable ssh backdoor in interactive mode
Date: Wed, 25 Mar 2026 20:07:50 +0000
Message-ID: <503493.patch.52a797e45f5c@nixpkgs.nixlore.dev>
In-Reply-To: <503493@nixpkgs.nixlore.dev>
References: <503493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503493/commits/52a797e45f5cdf57e68c0350dadbb55ecb0d2646
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 33e6a3abeff6bb2ad4e1178270810e8b961c6a4f)
---
 nixos/tests/radicle-ci-broker.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/radicle-ci-broker.nix b/nixos/tests/radicle-ci-broker.nix
index 6fb0953daac8..bfb0f39b5b40 100644
--- a/nixos/tests/radicle-ci-broker.nix
+++ b/nixos/tests/radicle-ci-broker.nix
@@ -69,6 +69,9 @@ in
       ];
     };
 
+  interactive.sshBackdoor.enable = true;
+  interactive.defaults.virtualisation.graphics = false;
+
   testScript = ''
     import json
     import time
