From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/radicle-ci-broker: enable ssh backdoor in interactive mode
Date: Tue, 24 Mar 2026 09:44:02 +0000
Message-ID: <502983.patch.33e6a3abeff6@nixpkgs.nixlore.dev>
In-Reply-To: <502983@nixpkgs.nixlore.dev>
References: <502983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502983/commits/33e6a3abeff6bb2ad4e1178270810e8b961c6a4f
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/radicle-ci-broker.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/radicle-ci-broker.nix b/nixos/tests/radicle-ci-broker.nix
index 19f48aa33fe0..28330c7784af 100644
--- a/nixos/tests/radicle-ci-broker.nix
+++ b/nixos/tests/radicle-ci-broker.nix
@@ -72,6 +72,9 @@ in
       ];
     };
 
+  interactive.sshBackdoor.enable = true;
+  interactive.defaults.virtualisation.graphics = false;
+
   testScript = ''
     import json
     import time
