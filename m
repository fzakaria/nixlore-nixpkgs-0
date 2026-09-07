From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/freshrss: fix assertion
Date: Mon, 07 Sep 2026 17:53:48 +0000
Message-ID: <560968.patch.b9ecb1d91aac@nixpkgs.nixlore.dev>
In-Reply-To: <560968@nixpkgs.nixlore.dev>
References: <560968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560968/commits/b9ecb1d91aac229a357d2d8837a4cb3700df066c
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `<title>` content no longer includes a dot.
---
 nixos/tests/freshrss/none-auth.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/freshrss/none-auth.nix b/nixos/tests/freshrss/none-auth.nix
index b87da4522538..9dee23e90aa6 100644
--- a/nixos/tests/freshrss/none-auth.nix
+++ b/nixos/tests/freshrss/none-auth.nix
@@ -15,6 +15,6 @@
     machine.wait_for_unit("multi-user.target")
     machine.wait_for_open_port(80)
     response = machine.succeed("curl --fail-with-body --silent http://localhost:80/i/")
-    assert '<title> · FreshRSS</title>' in response, "FreshRSS stream page didn't load successfully"
+    assert '<title>FreshRSS</title>' in response, "FreshRSS stream page didn't load successfully"
   '';
 }
