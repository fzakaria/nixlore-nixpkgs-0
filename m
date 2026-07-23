From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igprof: 5.9.18 -> 6.0.0
Date: Thu, 23 Jul 2026 12:03:24 +0000
Message-ID: <544783.r4763818188@nixpkgs.nixlore.dev>
In-Reply-To: <544783@nixpkgs.nixlore.dev>
References: <544783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544783#pullrequestreview-4763818188
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```diff
diff --git a/pkgs/by-name/ig/igprof/package.nix b/pkgs/by-name/ig/igprof/package.nix
index a461c682c49e..6a359de6dfa1 100644
--- a/pkgs/by-name/ig/igprof/package.nix
+++ b/pkgs/by-name/ig/igprof/package.nix
@@ -34,7 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
     description = "Ignominous Profiler";
 
     longDescription = ''
```

It seems the `meta.broken` for `aarch64-linux` is no longer necessary.

See release notes:

> Fix a few ARM related issues by @ktf in https://github.com/igprof/igprof/pull/119

Once that is addressed, i'll send this PR, i want to get done with the pcre removal...
