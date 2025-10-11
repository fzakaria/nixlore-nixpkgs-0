From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/90] nixos/activemq: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:35 +0000
Message-ID: <450933.patch.1c51d8efcf73@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/1c51d8efcf7309eb951053aa3c6f49f9fd84236a
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/amqp/activemq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/amqp/activemq/default.nix b/nixos/modules/services/amqp/activemq/default.nix
index c59cd65fab5c..c725b66f30c5 100644
--- a/nixos/modules/services/amqp/activemq/default.nix
+++ b/nixos/modules/services/amqp/activemq/default.nix
@@ -36,7 +36,7 @@ in
       configurationDir = lib.mkOption {
         default = "${pkgs.activemq}/conf";
         defaultText = lib.literalExpression ''"''${pkgs.activemq}/conf"'';
-        type = lib.types.str;
+        type = lib.types.path;
         description = ''
           The base directory for ActiveMQ's configuration.
           By default, this directory is searched for a file named activemq.xml,
@@ -55,7 +55,7 @@ in
         '';
       };
       baseDir = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/var/activemq";
         description = ''
           The base directory where ActiveMQ stores its persistent data and logs.
