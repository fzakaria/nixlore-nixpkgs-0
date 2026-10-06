From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pinnacle: accept newer cqueues releases
Date: Tue, 06 Oct 2026 21:38:32 +0000
Message-ID: <571065.patch.e37efe0184e9@nixpkgs.nixlore.dev>
In-Reply-To: <571065@nixpkgs.nixlore.dev>
References: <571065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571065/commits/e37efe0184e959d33b4a9803139c51afe18757ee
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Lua client API rockspec pins cqueues to `~> 20200726`, which only
accepts that release, so luarocks rejects cqueues 20261006. Relax it to
a lower bound, as is already done for compat53.

Assisted-by: Claude (Opus 5.5)
---
 pkgs/by-name/pi/pinnacle/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pinnacle/package.nix b/pkgs/by-name/pi/pinnacle/package.nix
index ca86080c1177..76469061d9d6 100644
--- a/pkgs/by-name/pi/pinnacle/package.nix
+++ b/pkgs/by-name/pi/pinnacle/package.nix
@@ -63,7 +63,8 @@ let
 
     postConfigure = ''
       substituteInPlace "$rockspecFilename" \
-        --replace-fail '"compat53 ~> 0.14"' '"compat53 >= 0.14"'
+        --replace-fail '"compat53 ~> 0.14"' '"compat53 >= 0.14"' \
+        --replace-fail '"cqueues ~> 20200726"' '"cqueues >= 20200726"'
     '';
 
     propagatedBuildInputs = with lua54Packages; [
