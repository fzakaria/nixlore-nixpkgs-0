From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openttd: fix build with gcc 15
Date: Sat, 27 Dec 2025 14:57:17 +0000
Message-ID: <474572.patch.d742718dd448@nixpkgs.nixlore.dev>
In-Reply-To: <474572@nixpkgs.nixlore.dev>
References: <474572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474572/commits/d742718dd4487e33c2ba8114b37bdf1cd43a3576
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openttd/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
index e260175e7af8..f690f2a09ceb 100644
--- a/pkgs/games/openttd/default.nix
+++ b/pkgs/games/openttd/default.nix
@@ -82,6 +82,12 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/OpenTTD/OpenTTD/commit/14fac2ad37bfb9cec56b4f9169d864f6f1c7b96e.patch";
       hash = "sha256-L35ybnTKPO+HVP/7ZYzWM2mA+s1RAywhofSuzpy/6sc=";
     })
+
+    (fetchpatch {
+      name = "fix-GCC-15-due-to-missing-CRTP-usage.patch";
+      url = "https://github.com/OpenTTD/OpenTTD/commit/db36e61807955c896267d6585de0577efd30465d.patch";
+      hash = "sha256-wJqboBuB+gcn1UPoTlym9IaL7tXtdKEp/E474vG5rYk=";
+    })
   ];
 
   nativeBuildInputs = [
