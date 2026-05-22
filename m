From: "Elias Hanelt" <eliash@beecorp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stm32cubeprogrammer: enable strictDeps/__structuredAttrs on FHS wrapper (NPV-164, NPV-166)
Date: Fri, 22 May 2026 20:54:20 +0000
Message-ID: <523151.patch.b575837949e1@nixpkgs.nixlore.dev>
In-Reply-To: <523151@nixpkgs.nixlore.dev>
References: <523151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523151/commits/b575837949e18385d83cf36e72c13cbfaad5191c
X-GitHub-Login: beeelias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stm32cubeprogrammer/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/st/stm32cubeprogrammer/package.nix b/pkgs/by-name/st/stm32cubeprogrammer/package.nix
index b067e4872949..598df44e69d5 100644
--- a/pkgs/by-name/st/stm32cubeprogrammer/package.nix
+++ b/pkgs/by-name/st/stm32cubeprogrammer/package.nix
@@ -288,6 +288,10 @@ in
 buildFHSEnv {
   pname = "stm32cubeprogrammer";
   inherit version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   runScript = "${package}/bin/.STM32CubeProgrammer-inner";
 
   extraInstallCommands = ''
