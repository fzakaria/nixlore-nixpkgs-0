From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.9.8
Date: Tue, 11 Aug 2026 21:27:30 +0000
Message-ID: <550774.rc3761845395@nixpkgs.nixlore.dev>
In-Reply-To: <550774.patch.08b7947430ac@nixpkgs.nixlore.dev>
References: <550774@nixpkgs.nixlore.dev> <550774.patch.08b7947430ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550774#discussion_r3761845395
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
> @@ -0,0 +1,226 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "PrimeIntellect-ai";
> +    repo = "prime-agent";
> +    rev = "95afd319a78ae017a41241d50b013d656a0685ce";
> +    hash = "sha256-0QheD6herrWiLxEugmQytSJ0yd48SY+k7uDHiS88AoA=";
> +    # The upstream lockfile omits registry metadata for workspace dependencies.
> +    postFetch = "${lib.getExe npm-lockfile-fix} $out/package-lock.json";

I caught a sandbox failure on darwin with the version bump. I had missed it 1st time, because I inspected the source before building

This patch fixes it:

patch
```diff
diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
index dad923be1d81..56cbf020b2cb 100644
--- a/pkgs/by-name/pr/prime-agent/package.nix
+++ b/pkgs/by-name/pr/prime-agent/package.nix
@@ -7,6 +7,7 @@
   fetchzip,
   autoPatchelfHook,
   bash,
+  cacert,
   cairo,
   fd,
   git,
@@ -74,7 +75,10 @@ buildNpmPackage (finalAttrs: {
     rev = "95afd319a78ae017a41241d50b013d656a0685ce";
     hash = "sha256-0QheD6herrWiLxEugmQytSJ0yd48SY+k7uDHiS88AoA=";
     # The upstream lockfile omits registry metadata for workspace dependencies.
-    postFetch = "${lib.getExe npm-lockfile-fix} $out/package-lock.json";
+    postFetch = ''
+      ${lib.optionalString stdenv.hostPlatform.isDarwin "export REQUESTS_CA_BUNDLE=${cacert}/etc/ssl/certs/ca-bundle.crt"}
+      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
+    '';
   };
 
   patches = [
```
