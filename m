From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installIconsHook: init
Date: Thu, 04 Jun 2026 16:18:10 +0000
Message-ID: <527753.rc3357418051@nixpkgs.nixlore.dev>
In-Reply-To: <527753.rc3352281738@nixpkgs.nixlore.dev>
References: <527753@nixpkgs.nixlore.dev> <527753.rc3352281738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527753#discussion_r3357418051
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/installIconsHook.section.md b/doc/hooks/installIconsHook.section.md
> @@ -0,0 +1,165 @@
> [...]
> +An attribute set of icons to install, and the path to install them from.
> +This path is relative to the current working directory, usually [`sourceRoot`](#var-stdenv-sourceRoot).
> +
> +There are specific attributes that are looked at by the hook, any others will be ignored.
> +
> +All of the attributes are optional, and do not need to all be filled in. Any combination is valid.
> +
> +The following attributes interpreted as PNG images. Setting the path to other formats may result in unpredicable behavior at realization time, or at closure runtime.

I originally had it check via image magick identify, but my thought is if someone does that they should stop hitting themselves. Since icons are used in many applications it would be nice not to have imagemagick in the closure of this hook IMO.
