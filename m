From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/61] nixos/freetube: fix `machine` usage deprecation
Date: Mon, 04 May 2026 20:33:15 +0000
Message-ID: <516623.patch.69eb0ce7388d@nixpkgs.nixlore.dev>
In-Reply-To: <516623@nixpkgs.nixlore.dev>
References: <516623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516623/commits/69eb0ce7388df039603a161624155aed11ea8126
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/freetube.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/freetube.nix b/nixos/tests/freetube.nix
index 1d4b59a03102..2be5c67754e3 100644
--- a/nixos/tests/freetube.nix
+++ b/nixos/tests/freetube.nix
@@ -41,6 +41,7 @@ let
 
         testScript = ''
           start_all()
+          machine = ${name}
           machine.wait_for_unit('graphical.target')
           machine.wait_for_text('Your Subscription list is currently empty')
           machine.send_key("ctrl-r")
