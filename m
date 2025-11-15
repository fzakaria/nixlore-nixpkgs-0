From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6Packages.qzxing: Fix build
Date: Sat, 15 Nov 2025 01:18:37 +0000
Message-ID: <461731.rc2529362706@nixpkgs.nixlore.dev>
In-Reply-To: <461731.patch.575498d62884@nixpkgs.nixlore.dev>
References: <461731@nixpkgs.nixlore.dev> <461731.patch.575498d62884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461731#discussion_r2529362706
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qzxing/default.nix b/pkgs/development/libraries/qzxing/default.nix
> @@ -19,6 +19,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-ASgsF5ocNWAiIy2jm6ygpDkggBcEpno6iVNWYkuWcVI=";
>    };
>  
> +  # greaterThan/lessThan don't handle versions, use versionAtLeast/versionAtMost instead
> +  # Versions are different due to versionAtLeast/-Most using an inclusive limit, while greater-/lessThan use exclusive ones
> +  postPatch = ''
> +    substituteInPlace src/QZXing-components.pri \
> +      --replace-fail 'lessThan(QT_VERSION, 6.2)' 'versionAtMost(QT_VERSION, 6.1)' \

Would be good to report to upstream
