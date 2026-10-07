From: "MythbladeStudios" <201421987+MythbladeStudios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tela-circle-icon-theme: remove broken symlinks
Date: Wed, 07 Oct 2026 01:07:48 +0000
Message-ID: <571126.patch.9e32df0a175b@nixpkgs.nixlore.dev>
In-Reply-To: <571126@nixpkgs.nixlore.dev>
References: <571126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571126/commits/9e32df0a175bcb1a601dfc9baa5e44396e3f6454
X-GitHub-Login: MythbladeStudios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tela-circle-icon-theme/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/te/tela-circle-icon-theme/package.nix b/pkgs/by-name/te/tela-circle-icon-theme/package.nix
index 6095924b6700..b3e52468d60d 100644
--- a/pkgs/by-name/te/tela-circle-icon-theme/package.nix
+++ b/pkgs/by-name/te/tela-circle-icon-theme/package.nix
@@ -75,6 +75,9 @@ lib.checkListOfEnum "tela-circle-icon-theme: color variants"
         ${lib.optionalString circularFolder "-c"} \
         ${if allColorVariants then "-a" else toString colorVariants}
 
+      # remove broken symlinks
+      find $out -xtype l -print -delete
+
       jdupes --quiet --link-soft --recurse $out/share
 
       runHook postInstall
