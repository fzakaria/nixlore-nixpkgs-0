From: "vimpostor" <vimpostor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update arcan
Date: Sun, 26 Oct 2025 21:18:05 +0000
Message-ID: <436263.c3448931834@nixpkgs.nixlore.dev>
In-Reply-To: <436263@nixpkgs.nixlore.dev>
References: <436263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436263#issuecomment-3448931834
X-GitHub-Login: vimpostor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also fix the cmake error without bumping openal:
```diff
diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
index 9f42fedad7c7..272c3b59ae8f 100644
--- a/pkgs/by-name/ar/arcan/package.nix
+++ b/pkgs/by-name/ar/arcan/package.nix
@@ -113,6 +113,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals useEspeak [ espeak-ng ];
 
+
+  CMAKE_POLICY_VERSION_MINIMUM = "3.5";
+
   cmakeFlags = [
     # The upstream project recommends tagging the distribution
     (lib.cmakeFeature "DISTR_TAG" "Nixpkgs")
```

> Arcan also have a codeberg mirror

I would recommend using that, since the current fossil host has been having regular downtimes in the past months, presumably due to the usual LLM scraping bots.
