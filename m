From: "Tony Wasserka" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/mobilizon: check for correct directory owner
Date: Fri, 13 Feb 2026 22:35:19 +0000
Message-ID: <490247.patch.cacd31955142@nixpkgs.nixlore.dev>
In-Reply-To: <490247@nixpkgs.nixlore.dev>
References: <490247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490247/commits/cacd3195514285363c3917a2537bfe52274c05fb
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mobilizon.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/mobilizon.nix b/nixos/tests/mobilizon.nix
index 1a07c5fc2732..5800ac702f16 100644
--- a/nixos/tests/mobilizon.nix
+++ b/nixos/tests/mobilizon.nix
@@ -43,5 +43,11 @@ in
     server.wait_for_unit("mobilizon.service")
     server.wait_for_open_port(${toString port})
     server.succeed("curl --fail https://${mobilizonDomain}/")
+
+    # Verify ownership is set up correctly
+    owner = server.succeed("stat -c '%U' /var/lib/mobilizon/sitemap").rstrip()
+    assert owner == "mobilizon", f"unexpected owner: {owner}"
+    owner = server.succeed("stat -c '%U' /var/lib/mobilizon/uploads").rstrip()
+    assert owner == "mobilizon", f"unexpected owner: {owner}"
   '';
 }
