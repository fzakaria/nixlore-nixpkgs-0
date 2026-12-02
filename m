From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] level-zero: modernize
Date: Wed, 02 Dec 2026 14:23:40 +0000
Message-ID: <587363.r6152458099@nixpkgs.nixlore.dev>
In-Reply-To: <587363@nixpkgs.nixlore.dev>
References: <587363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587363#pullrequestreview-6152458099
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I agree with the comment by @SuperSandro2000. Also, the dev split broke blender-oneapi. This results in `Could NOT find LevelZero (missing: LEVEL_ZERO_INCLUDE_DIR)` in configure, so we need a patch to `pkgs/by-name/bl/blender/package.nix`. The patched version of Blender built successfully, and I was able to render the default scene on an Arc Pro B70.
```diff
-    (lib.cmakeFeature "LEVEL_ZERO_ROOT_DIR" "${level-zero}")
+    (lib.cmakeFeature "LEVEL_ZERO_INCLUDE_DIR" "${lib.getDev level-zero}/include")
+    (lib.cmakeFeature "LEVEL_ZERO_LIBRARY" "${lib.getLib level-zero}/lib/libze_loader${stdenv.hostPlatform.extensions.sharedLibrary}")
```
