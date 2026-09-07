From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/calibre-server: fix `basicAuth` test
Date: Mon, 07 Sep 2026 17:48:39 +0000
Message-ID: <560965.patch.729f7574f8d6@nixpkgs.nixlore.dev>
In-Reply-To: <560965@nixpkgs.nixlore.dev>
References: <560965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560965/commits/729f7574f8d697e0eac4b81636cf7bfe26982175
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously fetching `/` would require credentials, but this is no longer
the case. Editing the test to fetch another auth-protected endpoint
fixed it.
---
 nixos/tests/calibre-server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/calibre-server.nix b/nixos/tests/calibre-server.nix
index 77b92709042d..46d39a637bde 100644
--- a/nixos/tests/calibre-server.nix
+++ b/nixos/tests/calibre-server.nix
@@ -64,7 +64,7 @@ let
       calibreScript = ''
         wait_for_unit("calibre-server.service")
         wait_for_open_port(8888)
-        fail("curl --fail http://127.0.0.1:8888")
+        fail("curl --fail http://127.0.0.1:8888/opds")
       '';
     };
   };
