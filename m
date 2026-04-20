From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] nixos/freetube: fix `machine` usage deprecation
Date: Mon, 20 Apr 2026 20:15:49 +0000
Message-ID: <511859.patch.69eb0ce7388d@nixpkgs.nixlore.dev>
In-Reply-To: <511859@nixpkgs.nixlore.dev>
References: <511859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511859/commits/69eb0ce7388df039603a161624155aed11ea8126
X-GitHub-Login: Ma27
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
