From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dependency-track: 4.14.1 -> 4.14.2; include patch for node 22 support
Date: Tue, 07 Jul 2026 19:00:19 +0000
Message-ID: <539270.rc3538958144@nixpkgs.nixlore.dev>
In-Reply-To: <539270.rc3538664039@nixpkgs.nixlore.dev>
References: <539270@nixpkgs.nixlore.dev> <539270.rc3538664039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539270#discussion_r3538958144
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dependency-track/package.nix b/pkgs/by-name/de/dependency-track/package.nix
> @@ -13,28 +13,32 @@
> [...]
> +  version = "4.14.2";
>  
>    frontend = buildNpmPackage {
>      pname = "dependency-track-frontend";
>      inherit version;
>  
> -    # TODO: pinned due to build error on node 22
> -    nodejs = nodejs_20;

It builds with Node.js 24 (which is the current default in nixpkgs), in my opinion we should pin the node version down unless there is a compatibility issue with newer versions.
