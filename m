From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starfox64recomp: init at 1.0.3
Date: Wed, 31 Dec 2025 20:58:19 +0000
Message-ID: <474000.rc2655883547@nixpkgs.nixlore.dev>
In-Reply-To: <474000.patch.6b2f6221e7ec@nixpkgs.nixlore.dev>
References: <474000@nixpkgs.nixlore.dev> <474000.patch.6b2f6221e7ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474000#discussion_r2655883547
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/sm64tools/package.nix b/pkgs/by-name/sm/sm64tools/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  version = "0.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "queueRAM";
> +    repo = "sm64tools";
> +    tag = "sm64extendv${finalAttrs.version}";
> +    hash = "sha256-fFbSuwSV6USxxjGx0Zn/TCEyqggQeNcHruyiPf41ts0=";
> +    fetchSubmodules = true;

It only fetches `stb`, we can use nixpkgs version.

```diff
diff --git a/pkgs/by-name/sm/sm64tools/package.nix b/pkgs/by-name/sm/sm64tools/package.nix
index 6fcfd3dd46..39d14d9e04 100644
--- a/pkgs/by-name/sm/sm64tools/package.nix
+++ b/pkgs/by-name/sm/sm64tools/package.nix
@@ -8,6 +8,7 @@
   libpng,
   libyaml,
   zlib,
+  stb,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -18,8 +19,7 @@
     owner = "queueRAM";
     repo = "sm64tools";
     tag = "sm64extendv${finalAttrs.version}";
-    hash = "sha256-fFbSuwSV6USxxjGx0Zn/TCEyqggQeNcHruyiPf41ts0=";
-    fetchSubmodules = true;
+    hash = "sha256-QWHD4TwTWYYSWE/zaCKdnSjsfoHPS21xNdTx0mP1imo=";
   };
 
   hardeningDisable = [ "format" ];
@@ -40,6 +40,7 @@
     libpng
     libyaml
     zlib
+    stb
   ];
 
   installPhase = ''
```
