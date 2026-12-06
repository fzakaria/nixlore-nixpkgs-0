From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] josm: build from source instead of .jar files
Date: Sun, 06 Dec 2026 08:53:20 +0000
Message-ID: <596297.c7454706862@nixpkgs.nixlore.dev>
In-Reply-To: <596297@nixpkgs.nixlore.dev>
References: <596297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596297#issuecomment-7454706862
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here you go, this works:

```diff
diff --git a/pkgs/by-name/jo/josm/package.nix b/pkgs/by-name/jo/josm/package.nix
index fedd39a8aacd..6005f91184e4 100644
--- a/pkgs/by-name/jo/josm/package.nix
+++ b/pkgs/by-name/jo/josm/package.nix
@@ -107,6 +107,7 @@ stdenv.mkDerivation {
   '';
 
   passthru = {
+    inherit rdeps;
     updateScript = ./update.sh;
   };
 
diff --git a/pkgs/by-name/jo/josm/update.sh b/pkgs/by-name/jo/josm/update.sh
index b49f40de3267..018a83ddb034 100755
--- a/pkgs/by-name/jo/josm/update.sh
+++ b/pkgs/by-name/jo/josm/update.sh
@@ -14,3 +14,4 @@ version="$(curl https://josm.openstreetmap.de/apt/pool/universe/j/josm/ |
 pkgHash="$(nurl -f fetchsvn -H https://josm.openstreetmap.de/svn/trunk "$version")"
 
 update-source-version josm "$version" "$pkgHash" --ignore-same-version --source-key=src
+update-source-version josm "$version" --ignore-same-version --source-key=rdeps
```
