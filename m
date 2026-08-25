From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyopenjtalk-plus: init at 0.4.1.post9, enable japanese support on piper-tts
Date: Tue, 25 Aug 2026 16:04:12 +0000
Message-ID: <556403.rc3854865517@nixpkgs.nixlore.dev>
In-Reply-To: <556403.rc3854518777@nixpkgs.nixlore.dev>
References: <556403@nixpkgs.nixlore.dev> <556403.rc3854518777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556403#discussion_r3854865517
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopenjtalk-plus/default.nix b/pkgs/development/python-modules/pyopenjtalk-plus/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +  preCheck = ''
> +    # the built extension modules are only present in $out
> +    # so we make sure to resolve pyopenjtalk from $out
> +    rm -r pyopenjtalk
> +    # dictionary files are only installed in compressed form (?),
> +    # the tests need the originals from the source (which we just deleted)
> +    export OPEN_JTALK_DICT_DIR=${finalAttrs.src}/pyopenjtalk/dictionary

Here's my proposal:
```diff
   preCheck = ''
     # the built extension modules are only present in $out
     # so we make sure to resolve pyopenjtalk from $out
-    rm -r pyopenjtalk
-    # dictionary files are only installed in compressed form (?),
-    # the tests need the originals from the source (which we just deleted)
-    export OPEN_JTALK_DICT_DIR=${finalAttrs.src}/pyopenjtalk/dictionary
+    mv pyopenjtalk _pyopenjtalk
+    # not all files in the dictionary dir are installed into $out
+    # however, the tests still need them, so we specify the original dictionary dir
+    export OPEN_JTALK_DICT_DIR=_pyopenjtalk/dictionary
   '';
```
