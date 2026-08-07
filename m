From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/26] bonfire-social.xla.deps: use FOD hash from ofborg, though I cannot reproduce it
Date: Fri, 07 Aug 2026 02:45:48 +0000
Message-ID: <550073.patch.2a284e012811@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073/commits/2a284e0128112be39dc90173f3e84d02c8e58fdb
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bonfire/deps/xla/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bonfire/deps/xla/default.nix b/pkgs/by-name/bo/bonfire/deps/xla/default.nix
index f1f73cb371a2..a74169f55bac 100644
--- a/pkgs/by-name/bo/bonfire/deps/xla/default.nix
+++ b/pkgs/by-name/bo/bonfire/deps/xla/default.nix
@@ -81,7 +81,8 @@ in
   fetchAttrs = {
     sha256 =
       {
-        x86_64-linux = "sha256-LsdpCdL/AY5qHDTBDKsN04xcywaD0nMddc56XxAvN78=";
+        # Warning(reproducibility): ofborg's hash, can't reproduce it on makemake.ngi.nixos.org
+        x86_64-linux = "sha256-A/aXveEGL1uhhoWzReqO+dCRIHfv5QDrPeYNBM7tNpQ=";
       }
       .${stdenv.hostPlatform.system} or (throw "unsupported system: ${stdenv.hostPlatform.system}");
     inherit (xla.deps)
