From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voicevox: patch to ignore node version
Date: Wed, 31 Dec 2025 14:01:52 +0000
Message-ID: <475597.c3702262723@nixpkgs.nixlore.dev>
In-Reply-To: <475597@nixpkgs.nixlore.dev>
References: <475597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475597#issuecomment-3702262723
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, here's what I came up with:

```patch
diff --git a/pkgs/by-name/vo/voicevox/package.nix b/pkgs/by-name/vo/voicevox/package.nix
index fc4276264487..0a0b60076f19 100644
--- a/pkgs/by-name/vo/voicevox/package.nix
+++ b/pkgs/by-name/vo/voicevox/package.nix
@@ -40,6 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];

   postPatch = ''
+    # don't fail if node version doesn't fit the constraint
+    substituteInPlace .npmrc \
+      --replace-fail "engine-strict=true" ""
+
     # unlock the overly specific pnpm package version pin
     # and also set version to a proper value
     jq "del(.packageManager) | .version = \"$version\"" package.json | sponge package.json
```

could you apply these changes and change back to using the default nodejs?
