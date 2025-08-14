From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jspecify: init at 1.0.0
Date: Thu, 14 Aug 2025 23:28:30 +0000
Message-ID: <433781.rc2277940953@nixpkgs.nixlore.dev>
In-Reply-To: <433781.patch.6098ce731ce1@nixpkgs.nixlore.dev>
References: <433781@nixpkgs.nixlore.dev> <433781.patch.6098ce731ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433781#discussion_r2277940953
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jspecify/package.nix b/pkgs/by-name/js/jspecify/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    groupId = "org.jspecify";
> +    artifactId = "jspecify";
> +    inherit version;
> +    hash = "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=";
> +  };
> +
> +  installPhase = ''
> +    install -m444 -D ${src}/share/java/*${pname}-${version}.jar "$out/share/java/${pname}-${version}.jar"

We have a shortcut:
```diff
diff --git a/pkgs/by-name/js/jspecify/package.nix b/pkgs/by-name/js/jspecify/package.nix
index 4c240ac660da..dfcad28109b9 100644
--- a/pkgs/by-name/js/jspecify/package.nix
+++ b/pkgs/by-name/js/jspecify/package.nix
@@ -16,7 +16,9 @@ stdenv.mkDerivation rec {
   };
 
   installPhase = ''
-    install -m444 -D ${src}/share/java/*${pname}-${version}.jar "$out/share/java/${pname}-${version}.jar"
+    runHook preInstall
+    install -Dm444 "${src.jar}" "$out/share/java/${pname}-${version}.jar"
+    runHook postInstall
   '';
 
   meta = {
```
