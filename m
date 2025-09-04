From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/53] home-assistant: pin pytraccar at 2.1.1
Date: Thu, 04 Sep 2025 14:04:20 +0000
Message-ID: <440176.patch.ef926c17b09a@nixpkgs.nixlore.dev>
In-Reply-To: <440176@nixpkgs.nixlore.dev>
References: <440176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440176/commits/ef926c17b09aedeb2f0a60054a1c9955d3ae502b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index f02a9123e9a2..fb37253dc9df 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -303,6 +303,16 @@ let
         };
       });
 
+      pytraccar = super.pytraccar.overridePythonAttrs (oldAttrs: rec {
+        version = "2.1.1";
+
+        src = fetchFromGitHub {
+          inherit (oldAttrs.src) owner repo;
+          tag = version;
+          hash = "sha256-WTRqYw66iD4bbb1aWJfBI67+DtE1FE4oiuUKpfVqypE=";
+        };
+      });
+
       # Pinned due to API changes ~1.0
       vultr = super.vultr.overridePythonAttrs (oldAttrs: rec {
         version = "0.1.2";
