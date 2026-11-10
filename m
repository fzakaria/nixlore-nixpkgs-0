From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] pinnacle: accept newer luaposix and lua-protobuf releases
Date: Tue, 10 Nov 2026 21:12:26 +0000
Message-ID: <586407.patch.ee55e9890ab7@nixpkgs.nixlore.dev>
In-Reply-To: <586407@nixpkgs.nixlore.dev>
References: <586407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586407/commits/ee55e9890ab72ef61343b1747faadfb9edc22065
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Lua client API rockspec pins luaposix to `~> 36.3` and lua-protobuf
to `~> 0.5`. luarocks already rejects luaposix 37.0, so the package does
not build, and it would reject lua-protobuf 0.6 as well. Relax both to
lower bounds, as is already done for compat53 and cqueues.
---
 pkgs/by-name/pi/pinnacle/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pinnacle/package.nix b/pkgs/by-name/pi/pinnacle/package.nix
index 76469061d9d6..10d0621119c4 100644
--- a/pkgs/by-name/pi/pinnacle/package.nix
+++ b/pkgs/by-name/pi/pinnacle/package.nix
@@ -64,7 +64,9 @@ let
     postConfigure = ''
       substituteInPlace "$rockspecFilename" \
         --replace-fail '"compat53 ~> 0.14"' '"compat53 >= 0.14"' \
-        --replace-fail '"cqueues ~> 20200726"' '"cqueues >= 20200726"'
+        --replace-fail '"cqueues ~> 20200726"' '"cqueues >= 20200726"' \
+        --replace-fail '"lua-protobuf ~> 0.5"' '"lua-protobuf >= 0.5"' \
+        --replace-fail '"luaposix ~> 36.3"' '"luaposix >= 36.3"'
     '';
 
     propagatedBuildInputs = with lua54Packages; [
