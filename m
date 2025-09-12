From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: 3.1.0 -> 4.0.2
Date: Fri, 12 Sep 2025 22:09:06 +0000
Message-ID: <441512.rc2345516587@nixpkgs.nixlore.dev>
In-Reply-To: <441512.patch.c158b6865ff5@nixpkgs.nixlore.dev>
References: <441512@nixpkgs.nixlore.dev> <441512.patch.c158b6865ff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441512#discussion_r2345516587
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crow-translate/package.nix b/pkgs/by-name/cr/crow-translate/package.nix
> @@ -5,59 +5,61 @@
> [...]
> +  ++ lib.optionals withPiper [
> +    onnxruntime
> +  ];
> +  cmakeFlags = [
> +    (lib.cmakeBool "ONNXRuntime_USE_STATIC" false)
> +    (lib.cmakeBool "WITH_PIPER_TTS" withPiper)
> +  ];
> +  postInstall = ''

I think it would be nice to attach a reason to this. Feel free to modify it as you see fit.

```suggestion
  # Necessary for KWin D-BUS authorization for taking screenshots, without
  # which the app falls back to interactive capture, which has some limitations.
  postInstall = ''
```
