From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notesnook: fix `sourceRoot` for darwin systems
Date: Thu, 27 Aug 2026 00:56:49 +0000
Message-ID: <556876.patch.6b4dcf225606@nixpkgs.nixlore.dev>
In-Reply-To: <556876@nixpkgs.nixlore.dev>
References: <556876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556876/commits/6b4dcf225606ac94026735426566a1fe42346a2e
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* the upstream `.dmg` packages the `Notesnook.app` in a nested `Install Notesnook` directory. So the `sourceRoot`
  needs to be adjusted appropriately. Whether this can be controlled via upstream electron build configuration is
  not known to me.

  It seems the directory name is inherited from this configuration in
  upstream --
  https://github.com/streetwriters/notesnook/blob/v3.4.6/apps/desktop/electron-builder.config.js#L137

Resolves: #556870
---
 pkgs/by-name/no/notesnook/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/notesnook/package.nix b/pkgs/by-name/no/notesnook/package.nix
index daff75fecf31..45b1d10a7ca5 100644
--- a/pkgs/by-name/no/notesnook/package.nix
+++ b/pkgs/by-name/no/notesnook/package.nix
@@ -96,7 +96,7 @@ let
 
     nativeBuildInputs = [ _7zz ];
 
-    sourceRoot = "Notesnook.app";
+    sourceRoot = "Install Notesnook/Notesnook.app";
 
     # 7zz did not unpack in setup hook for some reason, done manually here
     unpackPhase = ''
