From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] onetbb: Fix hwloc-related tests on !isx86
Date: Thu, 09 Oct 2025 01:45:39 +0000
Message-ID: <450089.c3383760756@nixpkgs.nixlore.dev>
In-Reply-To: <450089@nixpkgs.nixlore.dev>
References: <450089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450089#issuecomment-3383760756
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @qbisi for the suggestion to provide fake data for hwloc. I hope it is early enough that rebuilding onetbb on x86 wouldn't be too bad. Otherwise:

```
diff --git a/pkgs/by-name/on/onetbb/package.nix b/pkgs/by-name/on/onetbb/package.nix
index ad181f1464ca..8eeef06c63ca 100644
--- a/pkgs/by-name/on/onetbb/package.nix
+++ b/pkgs/by-name/on/onetbb/package.nix
@@ -94,7 +94,8 @@ stdenv.mkDerivation (finalAttrs: {
     NIX_LDFLAGS = lib.optionalString (
       stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17"
     ) "--undefined-version";
-
+  }
+  // lib.optionalAttrs (!stdenv.hostPlatform.isx86) {
     # Some test fail because hwloc tries to read /sys on non-x86, which doesn't
     # work in the build sandbox, so provide fake data to satisfy it
     # See: https://www-lb.open-mpi.org/projects/hwloc/doc/v2.12.2/synthetic.html
```

A hook for hwloc is too invasive for staging-next, so that wouldn't be useful here.
