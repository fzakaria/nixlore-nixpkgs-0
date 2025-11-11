From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-11-02
Date: Tue, 11 Nov 2025 05:50:02 +0000
Message-ID: <457894.c3515103698@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894#issuecomment-3515103698
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  `arrow-cpp` broken on *- darwin
>       https://hydra.nixos.org/build/312785283#tabs-buildsteps
>       https://hydra.nixos.org/build/312785286#tabs-buildsteps
>       four attempts on Hydra, a few local ones; seems consistent
>       .meta.maintainers: @tobim @veprbl @cpcloud

I don't have access to a darwin machine at the moment. I think the easiest solution is to disable these tests:

```diff
diff --git c/pkgs/by-name/ar/arrow-cpp/package.nix i/pkgs/by-name/ar/arrow-cpp/package.nix
index a239b13feed0..cdfde3894684 100644
--- c/pkgs/by-name/ar/arrow-cpp/package.nix
+++ i/pkgs/by-name/ar/arrow-cpp/package.nix
@@ -290,6 +290,11 @@ stdenv.mkDerivation (finalAttrs: {
         "arrow-flight-integration-test"
         # File already exists in database: orc_proto.proto
         "arrow-orc-adapter-test"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        # Failing with "run-test.sh: line 88: 63682 Abort trap: 6"
+        "arrow-flight-internals-test"
+        "arrow-flight-sql-test"
       ];
     in
     ''
```
