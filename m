From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kdePackages: enable macOS builds for KDE Connect and frameworks
Date: Sun, 18 Jan 2026 18:35:41 +0000
Message-ID: <481022.rc2702629777@nixpkgs.nixlore.dev>
In-Reply-To: <481022.patch.73b2ca516043@nixpkgs.nixlore.dev>
References: <481022@nixpkgs.nixlore.dev> <481022.patch.73b2ca516043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481022#discussion_r2702629777
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/kglobalaccel/default.nix b/pkgs/kde/frameworks/kglobalaccel/default.nix
> @@ -1,9 +1,20 @@
> [...]
> +
> +  extraCmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
> +    (lib.cmakeBool "KF_IGNORE_PLATFORM_CHECK" true)
> +    (lib.cmakeBool "WITH_X11" false)
> +  ];
> +
> +  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +    KF_IGNORE_PLATFORM_CHECK = "1";

Does KF_IGNORE_PLATFORM_CHECK really has to be in both env and cmake flags? That's likely a mistake
