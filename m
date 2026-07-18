From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmputil: 1.0.0 -> 1.1.0
Date: Sat, 18 Jul 2026 09:54:23 +0000
Message-ID: <512433.rc3608128246@nixpkgs.nixlore.dev>
In-Reply-To: <512433.patch.cd06978ff3ee@nixpkgs.nixlore.dev>
References: <512433@nixpkgs.nixlore.dev> <512433.patch.cd06978ff3ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512433#discussion_r3608128246
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmputil/package.nix b/pkgs/by-name/bm/bmputil/package.nix
> @@ -1,30 +1,31 @@
> [...]
> +  cargoHash = "sha256-/I1chzqnhgky/+cKGhFrdgZvoLGM9P75ga5UDTMOI3Q=";
>  
>    nativeBuildInputs = [ pkg-config ];
>  
>    buildInputs = [
> -    openssl # can be removed once https://github.com/blackmagic-debug/bmputil/commit/5fa01c20902a3f2570fed58ee66f2241546dd6d7 is released
> +    udev
>    ];

```suggestion
  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
    udev
  ];
```
