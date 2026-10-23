From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.zookeeper: fix build with GCC
Date: Fri, 23 Oct 2026 08:04:31 +0000
Message-ID: <577704.patch.82f6fefac641@nixpkgs.nixlore.dev>
In-Reply-To: <577704@nixpkgs.nixlore.dev>
References: <577704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577704/commits/82f6fefac641c3cef21157208843d9baad224f8f
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 2851836b3ebd..68bed2245d86 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -1222,5 +1222,7 @@ in
 
   zookeeper = attrs: {
     buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ cctools ];
+    # avoid failing on strchr discarding const
+    env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-Wno-error=discarded-qualifiers";
   };
 }
