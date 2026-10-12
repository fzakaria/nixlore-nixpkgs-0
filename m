From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/vikunja: reasonable default settings
Date: Mon, 12 Oct 2026 16:17:53 +0000
Message-ID: <573265.patch.48d9b085a956@nixpkgs.nixlore.dev>
In-Reply-To: <573265@nixpkgs.nixlore.dev>
References: <573265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573265/commits/48d9b085a95679077d85dccab29bfdb0f274c053
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/web-apps/vikunja.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
index eb445a043dc2..3286041c1f29 100644
--- a/nixos/modules/services/web-apps/vikunja.nix
+++ b/nixos/modules/services/web-apps/vikunja.nix
@@ -35,17 +35,19 @@ in
         "http"
         "https"
       ];
+      default = "http";
       description = ''
         Whether the site is available via http or https.
       '';
     };
     frontendHostname = lib.mkOption {
       type = lib.types.str;
+      default = "localhost";
       description = "The Hostname under which the frontend is running.";
     };
     address = lib.mkOption {
       type = lib.types.str;
-      default = "";
+      default = "127.0.0.1";
       description = "The IP address to bind to.";
     };
     port = lib.mkOption {
