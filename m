From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Sun, 03 May 2026 16:40:31 +0000
Message-ID: <507754.rc3178423711@nixpkgs.nixlore.dev>
In-Reply-To: <507754.rc3178297999@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.rc3178297999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3178423711
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,256 @@
> [...]
> +
> +  env = {
> +    ORT_LIB_LOCATION = "${onnxruntime}/lib";
> +    ORT_PREFER_DYNAMIC_LINK = "1";
> +    GST_PLUGIN_SYSTEM_PATH_1_0 = lib.optionalString stdenv.hostPlatform.isLinux (
> +      lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" gstPlugins
> +    );
> +    OPENSSL_NO_VENDOR = "1";

Added comments. Any other parts non-obvious?
