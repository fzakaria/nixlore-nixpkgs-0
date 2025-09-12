From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: 3.1.0 -> 4.0.2
Date: Fri, 12 Sep 2025 19:25:32 +0000
Message-ID: <441512.rc2345236176@nixpkgs.nixlore.dev>
In-Reply-To: <441512.patch.c158b6865ff5@nixpkgs.nixlore.dev>
References: <441512@nixpkgs.nixlore.dev> <441512.patch.c158b6865ff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441512#discussion_r2345236176
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crow-translate/package.nix b/pkgs/by-name/cr/crow-translate/package.nix
> @@ -5,59 +5,64 @@
> [...]
> -  preFixup = ''
> -    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
> +  ++ lib.optionals withPiper [
> +    onnxruntime
> +  ];
> +  cmakeFlags = [
> +    (lib.cmakeBool "ONNXRuntime_USE_STATIC" false)
> +    (lib.cmakeFeature "WITH_PIPER_TTS" (if withPiper then "ON" else "OFF"))

```suggestion
    (lib.cmakeBool "WITH_PIPER_TTS" withPiper)
```
