From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Fri, 06 Nov 2026 10:25:06 +0000
Message-ID: <583190.rc4491417131@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4486321956@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4486321956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4491417131
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-extras/package.nix b/pkgs/by-name/ma/magnum-extras/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +assert lib.assertMsg (
> +  !(withUi && !magnum.args.withGlxApplication)
> +) "magnum-extras: withUi=true requires magnum needs to be built with withGlxApplication=true";
> +
> +assert lib.assertMsg (
> +  !(withUiGallery && !magnum.args.withGlxApplication)
> +) "magnum-extras: withUi=true requires magnum needs to be built with withGlxApplication=true";

You are right, I'm not sure why I thought this was needed.
I also made sure that examples / plugins now build magnum with whatever option they need to run, so no more asserts.
