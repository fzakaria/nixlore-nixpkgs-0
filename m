From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.paddlepaddle: add unsupported system throw
Date: Sat, 03 Jan 2026 23:17:07 +0000
Message-ID: <476736.patch.e2f53b2f7259@nixpkgs.nixlore.dev>
In-Reply-To: <476736@nixpkgs.nixlore.dev>
References: <476736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476736/commits/e2f53b2f7259b8039a6a41d520f968d860aa89da
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paddlepaddle/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
index c0a6212a3380..96bdf6a76480 100644
--- a/pkgs/development/python-modules/paddlepaddle/default.nix
+++ b/pkgs/development/python-modules/paddlepaddle/default.nix
@@ -40,7 +40,8 @@ let
         lib.replaceStrings [ "." ] [ "" ] cudaPackages.cudatoolkit.version
       }"."${pyShortVersion}"
     else
-      sources."${stdenv.hostPlatform.system}"."cpu"."${pyShortVersion}";
+      sources."${stdenv.hostPlatform.system}"."cpu"."${pyShortVersion}"
+        or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   platform = sources."${stdenv.hostPlatform.system}".platform;
   src =
     if cudaSupport then
