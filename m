From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: 3.1.0 -> 4.0.2
Date: Fri, 12 Sep 2025 19:58:34 +0000
Message-ID: <441512.rc2345317193@nixpkgs.nixlore.dev>
In-Reply-To: <441512.rc2344285430@nixpkgs.nixlore.dev>
References: <441512@nixpkgs.nixlore.dev> <441512.rc2344285430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441512#discussion_r2345317193
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crow-translate/package.nix b/pkgs/by-name/cr/crow-translate/package.nix
> @@ -5,65 +5,86 @@
> [...]
> +    tesseract5
> +    qt6.qtbase
> +    qt6.qtmultimedia
> +    qt6.qtscxml
> +    qt6.qtspeech
> +    fmt
> +    spdlog
> +    onnxruntime

No worries, what you did is good and is quite similar to `finalAttrs.passthru`, but the difference is in how you'd override the package:

```nix
crow-translate.override {
  withPiper = false;
}
```

vs

```nix
crow-translate.overrideAttrs {
  passthru.withPiper = false;
}
```

I think currently the first pattern is currently more used in Nixpkgs, but I just wanted to experiment with `passthru`.
