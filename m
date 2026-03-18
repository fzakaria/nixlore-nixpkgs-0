From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/tests/radicle: enable ssh backdoor in interactive mode
Date: Wed, 18 Mar 2026 16:06:48 +0000
Message-ID: <501062.patch.9c21a895a542@nixpkgs.nixlore.dev>
In-Reply-To: <501062@nixpkgs.nixlore.dev>
References: <501062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501062/commits/9c21a895a542d1c879b55e00b5f897dff5635344
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/radicle.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/radicle.nix b/nixos/tests/radicle.nix
index 21fc208d8255..d3c1136a70bf 100644
--- a/nixos/tests/radicle.nix
+++ b/nixos/tests/radicle.nix
@@ -120,6 +120,9 @@ in
     };
   };
 
+  interactive.sshBackdoor.enable = true;
+  interactive.defaults.virtualisation.graphics = false;
+
   testScript =
     { nodes, ... }@args:
     ''
