From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: use system CA certificates
Date: Wed, 21 Oct 2026 15:10:03 +0000
Message-ID: <576870.rc4338491228@nixpkgs.nixlore.dev>
In-Reply-To: <576870.patch.e6b800960687@nixpkgs.nixlore.dev>
References: <576870@nixpkgs.nixlore.dev> <576870.patch.e6b800960687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576870#discussion_r4338491228
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localsend/linux.nix b/pkgs/by-name/lo/localsend/linux.nix
> @@ -114,8 +115,13 @@ flutter341.buildFlutterApplication (finalAttrs: {
> [...]
> -      inherit (finalAttrs) version src;
> -      cargoHash = "sha256-mdyWYfzS6YieY+dwQXREZJDo4PEKO5W9C3A3XGWoDKI=";
> +      inherit (finalAttrs) version;
> +      # use the system CA trust store instead of the vendored webpki-roots
> +      src = applyPatches {
> +        src = finalAttrs.src;
> +        patches = [ ./native-roots.patch ];
> +      };

Why not use something like cargoPatches here?
