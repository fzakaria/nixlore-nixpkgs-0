From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mornye: init at 5.3.1
Date: Tue, 08 Dec 2026 10:19:43 +0000
Message-ID: <589649.rc4839228020@nixpkgs.nixlore.dev>
In-Reply-To: <589649.patch.a684132f58f4@nixpkgs.nixlore.dev>
References: <589649@nixpkgs.nixlore.dev> <589649.patch.a684132f58f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589649#discussion_r4839228020
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mornye/package.nix b/pkgs/by-name/mo/mornye/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +        x86_64-linux = "sha256-ep1hRVVxQPNKYfgEUzWmyi9siOCrfUJdn066DtgqeFc=";
> +        aarch64-linux = "sha256-Ji5PrL8VNiTJBRe+OX7reB9t5tQBsSvkejoHPx6uD08=";
> +      }
> +      .${stdenv.hostPlatform.system};
> +  };
> +
> +  appimageContents = appimageTools.extract { inherit pname version src; };
> +in

you can inline the let binding as done in https://github.com/NixOS/nixpkgs/pull/589655 :). This allows package consumers to more easily override aspects of the package :).
