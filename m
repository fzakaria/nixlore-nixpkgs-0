From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Sun, 17 May 2026 07:53:14 +0000
Message-ID: <507754.rc3254237121@nixpkgs.nixlore.dev>
In-Reply-To: <507754.patch.10d9c5372a0a@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.patch.10d9c5372a0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3254237121
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,275 @@
> [...]
> +
> +    # Normally GST plugins will live in their own folder. This conjoins them into one as the application expects.
> +    GST_PLUGIN_SYSTEM_PATH_1_0 = lib.optionalString stdenv.hostPlatform.isLinux (
> +      lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" gstPlugins
> +    );
> +  }
> +  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +    SWIFTC = lib.getExe swift; # Explicit so the Handy build system can avoid xcrun

The warning is due to:

> getExe: Package "swift-5.10.1" does not have the meta.mainProgram attribute.

Use:

```suggestion
    SWIFTC = lib.getExe' swift "swiftc"; # Explicit so the Handy build system can avoid xcrun
```

Sorry I assumed there is a `meta.mainProgram` set there. For the record the absence of a `meta.mainProgram` is justified - there are many executables there and it is hard to decide which is the main one.
