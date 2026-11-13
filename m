From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open62541: 1.4.22 -> 1.5.10, open62541pp: mark broken
Date: Fri, 13 Nov 2026 16:15:33 +0000
Message-ID: <561440.rc4565762216@nixpkgs.nixlore.dev>
In-Reply-To: <561440.patch.d8e78300abb5@nixpkgs.nixlore.dev>
References: <561440@nixpkgs.nixlore.dev> <561440.patch.d8e78300abb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561440#discussion_r4565762216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open62541pp/package.nix b/pkgs/by-name/op/open62541pp/package.nix
> @@ -6,6 +6,13 @@
>    open62541,
>  }:
>  
> +let
> +  # open62541pp is currently incompatible with open62541 >= 1.5.0.
> +  # Remove the workaround when open62541pp has been ported.
> +  # https://github.com/open62541pp/open62541pp/issues/695
> +  use-vendored-open62541 = lib.versionAtLeast open62541.version "1.5.0";

This is really not aligned with the distro idea of nixpkgs. Can we just mark it broken and leave it as is otherwise?
