From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] couchdb3: mark as broken on aarch64-darwin
Date: Tue, 07 Oct 2025 17:09:24 +0000
Message-ID: <449571.patch.11b98d298fa6@nixpkgs.nixlore.dev>
In-Reply-To: <449571@nixpkgs.nixlore.dev>
References: <449571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449571/commits/11b98d298fa6e6e39e8c6e3291e6c74295ac96fd
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/couchdb/3.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/http/couchdb/3.nix b/pkgs/servers/http/couchdb/3.nix
index afddb8344784..4f3239c6cd84 100644
--- a/pkgs/servers/http/couchdb/3.nix
+++ b/pkgs/servers/http/couchdb/3.nix
@@ -65,5 +65,6 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     platforms = platforms.all;
     maintainers = with maintainers; [ lostnet ];
+    broken = stdenv.isDarwin && stdenv.isAarch64;
   };
 }
