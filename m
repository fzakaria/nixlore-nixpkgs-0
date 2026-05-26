From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Tue, 26 May 2026 16:31:11 +0000
Message-ID: <507754.rc3305325318@nixpkgs.nixlore.dev>
In-Reply-To: <507754.rc3254237121@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.rc3254237121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3305325318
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

So this review suggestion fixed all the Darwin errors reported below? The PR should be ready now? If so, a nixpkgs-review that includes Darwin would be nice.
