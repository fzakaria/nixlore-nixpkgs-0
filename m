From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostunnel: conditional systemd
Date: Sat, 26 Jul 2025 08:33:50 +0000
Message-ID: <428551.patch.92f69f15441b@nixpkgs.nixlore.dev>
In-Reply-To: <428551@nixpkgs.nixlore.dev>
References: <428551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428551/commits/92f69f15441b8a5d9d178ca69aae8e54d99e36f1
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make the systemd-specific configuration of `ghostunnel`s service (see
portability](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/development/modular-services.md#portability-modular-service-portability).

The idea here is that making the module easier to use in systems not
using systemd could make for a best practice in writing such modules.
As `ghostunnel` is the first such portable module, it seems all the more
relevant to apply best practices there for when it is used as a source
of inspiration in portable modules for further applications.
---
 pkgs/by-name/gh/ghostunnel/service.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghostunnel/service.nix b/pkgs/by-name/gh/ghostunnel/service.nix
index 218b783629b2..485ce30fc8e0 100644
--- a/pkgs/by-name/gh/ghostunnel/service.nix
+++ b/pkgs/by-name/gh/ghostunnel/service.nix
@@ -220,7 +220,8 @@ in
         ++ optional cfg.unsafeTarget "--unsafe-target"
         ++ cfg.extraArguments;
     };
-
+  }
+  // lib.optionalAttrs (options ? systemd) {
     # refine the service
     systemd.service = {
       after = [ "network.target" ];
