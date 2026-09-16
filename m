From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/freshrss: fix extensions test for 1.30.0
Date: Wed, 16 Sep 2026 20:47:20 +0000
Message-ID: <564021.patch.370bc15b8169@nixpkgs.nixlore.dev>
In-Reply-To: <564021@nixpkgs.nixlore.dev>
References: <564021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564021/commits/370bc15b816933ad91aa82308f8904286de5a075
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/freshrss/extensions.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/freshrss/extensions.nix b/nixos/tests/freshrss/extensions.nix
index cbb033df4162..c5dda9b858e4 100644
--- a/nixos/tests/freshrss/extensions.nix
+++ b/nixos/tests/freshrss/extensions.nix
@@ -20,6 +20,7 @@
   ];
 
   testScript = ''
+    import json
     from lxml import etree
 
     machine.wait_for_unit("multi-user.target")
@@ -29,7 +30,7 @@
 
     # enable Title-Wrap extension
     tree = etree.HTML(response)
-    csrf = tree.xpath("/html/body/header/nav/form/input/@value")[0]
+    csrf = json.loads(tree.xpath('//script[@id="jsonVars"]/text()')[0])["context"]["csrf"]
     machine.succeed(f"curl --fail-with-body --silent 'http://localhost:80/i/?c=extension&a=enable&e=Title-Wrap' -d '_csrf={csrf}'")
     # verify that the Title-Wrap css is accessible.
     machine.succeed("curl --fail-with-body --silent 'http://localhost:80/ext.php?1=&f=xExtension-TitleWrap/static/title_wrap.css'")
