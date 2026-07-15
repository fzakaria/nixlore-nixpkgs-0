From: "shr3yas-k" <shr3yas-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minion: fix JavaFX NoClassDefFoundError on launch
Date: Wed, 15 Jul 2026 08:27:39 +0000
Message-ID: <539572.rc3585662437@nixpkgs.nixlore.dev>
In-Reply-To: <539572.rc3572906265@nixpkgs.nixlore.dev>
References: <539572@nixpkgs.nixlore.dev> <539572.rc3572906265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539572#discussion_r3585662437
X-GitHub-Login: shr3yas-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minion/package.nix b/pkgs/by-name/mi/minion/package.nix
> @@ -10,12 +10,14 @@
>  }:
>  
>  let
> -  openjfx_jdk = openjfx21.override { withWebKit = true; };
> +  openjfxJdk = openjfx21.override { withWebKit = true; };

This was actually mentioned in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#code-conventions.. under the Syntax header about using lower camel case for variables, so I just changed that before committing. but I've reverted the changes as its not really necessary and openjdk21 expects snake case for its attribute so that seems to be better, extra diff too
