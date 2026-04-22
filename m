From: "Sam Pointon" <sampointon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/shadow: allow lack of VT login in containers
Date: Wed, 22 Apr 2026 14:42:24 +0000
Message-ID: <512398.patch.f1ecd54a8818@nixpkgs.nixlore.dev>
In-Reply-To: <512398@nixpkgs.nixlore.dev>
References: <512398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512398/commits/f1ecd54a881840a5ecb803af7f37bdf8e1ce994d
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Containers can reasonably have no login facilities at all and be meant
to run 'lights out'; in this context, including pkgs.shadow is dead
weight - possibly as much as tens of megabytes, which is significant
relative to ideal container image sizes (also in the tens of megabytes
or low hundreds) and hence worth optimising.
---
 nixos/modules/programs/shadow.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
index d6d48af0f877..15dd25b152d8 100644
--- a/nixos/modules/programs/shadow.nix
+++ b/nixos/modules/programs/shadow.nix
@@ -178,7 +178,8 @@ in
     {
       assertions = [
         {
-          assertion = config.security.shadow.enable || config.services.greetd.enable;
+          assertion =
+            config.security.shadow.enable || config.services.greetd.enable || config.boot.isContainer;
           message = "You must enable at least one VT login method, either security.shadow.enable or services.greetd.enable";
         }
       ];
