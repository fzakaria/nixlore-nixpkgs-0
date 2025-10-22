From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: fix meta.position
Date: Wed, 22 Oct 2025 20:08:00 +0000
Message-ID: <454659.rc2453226768@nixpkgs.nixlore.dev>
In-Reply-To: <454659.rc2453204448@nixpkgs.nixlore.dev>
References: <454659@nixpkgs.nixlore.dev> <454659.rc2453204448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454659#discussion_r2453226768
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -144,6 +144,8 @@ let
>  
>        passthru = { inherit tests; };
>  
> +      # The recursiveUpdate below breaks default meta.position, so manually override it.
> +      pos = __curPos;

> I saw this, too, but didn't want to change it, assuming that the maintainers might need to use it again in the future or so.

But I think you're saying that they will *never* use it, essentially. I see...
