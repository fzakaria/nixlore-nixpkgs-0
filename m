From: "Christian Flach" <cmfcmf.flach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/opensnitch: Set connection timeout of 3s for faster tests
Date: Sat, 30 May 2026 09:40:35 +0000
Message-ID: <525893.patch.cb2fdc48abda@nixpkgs.nixlore.dev>
In-Reply-To: <525893@nixpkgs.nixlore.dev>
References: <525893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525893/commits/cb2fdc48abda3db51da396e98aaccfe2ebc093da
X-GitHub-Login: cmfcmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default connection timeout of curl appears to be much higher -
running these tests without specifying a connection timeout took around
10 minutes. With the timeout applied, the tests run within a few
seconds.

Note that I am not very familiar with these tests or NixOS tests in
general, but this seemed like a sensible change to me.
---
 nixos/tests/opensnitch.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/opensnitch.nix b/nixos/tests/opensnitch.nix
index 0e97717f45bd..31654fd8b77f 100644
--- a/nixos/tests/opensnitch.nix
+++ b/nixos/tests/opensnitch.nix
@@ -75,10 +75,10 @@ in
     lib.concatLines (
       map (m: ''
         client_blocked_${m}.wait_for_unit("opensnitchd.service")
-        client_blocked_${m}.fail("curl http://server")
+        client_blocked_${m}.fail("curl --connect-timeout 3 http://server")
 
         client_allowed_${m}.wait_for_unit("opensnitchd.service")
-        client_allowed_${m}.succeed("curl http://server")
+        client_allowed_${m}.succeed("curl --connect-timeout 3 http://server")
       '') monitorMethods
     )
     + ''
