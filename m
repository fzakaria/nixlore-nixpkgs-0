From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repath-studio: also fetch git dependencies in FOD
Date: Thu, 28 May 2026 08:09:05 +0000
Message-ID: <524015.rc3316269014@nixpkgs.nixlore.dev>
In-Reply-To: <524015.patch.d9612069489a@nixpkgs.nixlore.dev>
References: <524015@nixpkgs.nixlore.dev> <524015.patch.d9612069489a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524015#discussion_r3316269014
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/repath-studio/package.nix b/pkgs/by-name/re/repath-studio/package.nix
> @@ -146,48 +139,72 @@ buildNpmPackage (finalAttrs: {
> [...]
> +
>          runHook postInstall
>        '';
>  
>        dontFixup = true;
>  
> -      outputHash = "sha256-fwKeKfOIAWj9HQdXpEafZuJz5jwXNKpkS0JmuP3FXo0=";
> +      outputHash = "sha256-wpE6MAWXxrDq3Y8a+rr9PhBz9Qnj23HB+a+eselUf4Y=";

After I rolled back hashes from the previous version and re-ran the update script, the `pin-clojure.patch` file became empty, thus changing this hash:

```patch
diff --git a/pkgs/by-name/re/repath-studio/package.nix b/pkgs/by-name/re/repath-studio/package.nix
index 015b4c217d19..f6f1eb3cb986 100644
--- a/pkgs/by-name/re/repath-studio/package.nix
+++ b/pkgs/by-name/re/repath-studio/package.nix
@@ -196,7 +196,7 @@ buildNpmPackage (finalAttrs: {
 
       dontFixup = true;
 
-      outputHash = "sha256-wpE6MAWXxrDq3Y8a+rr9PhBz9Qnj23HB+a+eselUf4Y=";
+      outputHash = "sha256-OT6z1tZPBoBG9iVsWTGiQYFljnIi2XQ1uqoQjn98ias=";
       outputHashMode = "recursive";
       outputHashAlgo = "sha256";
     };
diff --git a/pkgs/by-name/re/repath-studio/pin-clojure.patch b/pkgs/by-name/re/repath-studio/pin-clojure.patch
index a49fccbf0bf9..e69de29bb2d1 100644
--- a/pkgs/by-name/re/repath-studio/pin-clojure.patch
+++ b/pkgs/by-name/re/repath-studio/pin-clojure.patch
@@ -1,12 +0,0 @@
-diff --git a/deps.edn b/deps.edn
-index 158801e..91ea375 100644
---- a/deps.edn
-+++ b/deps.edn
-@@ -1,5 +1,6 @@
- {:paths ["src"]
-- :deps {binaryage/devtools {:mvn/version "1.0.7"}
-+ :deps {org.clojure/clojure {:mvn/version "1.12.4"}
-+        binaryage/devtools {:mvn/version "1.0.7"}
-         camel-snake-kebab/camel-snake-kebab {:mvn/version "0.4.3"}
-         clj-kdtree/clj-kdtree {:git/url "https://github.com/abscondment/clj-kdtree.git"
-                                :sha "5ec321c5e8006db00fa8b45a8ed9eb0b8f3dd56d"
```
