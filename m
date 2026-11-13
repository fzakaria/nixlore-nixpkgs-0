From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open62541: 1.4.22 -> 1.5.10, open62541pp: mark broken
Date: Fri, 13 Nov 2026 18:00:04 +0000
Message-ID: <561440.rc4566819167@nixpkgs.nixlore.dev>
In-Reply-To: <561440.rc4565762216@nixpkgs.nixlore.dev>
References: <561440@nixpkgs.nixlore.dev> <561440.rc4565762216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561440#discussion_r4566819167
X-GitHub-Login: panicgh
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

Updated.

I couldn't find guidance on when it is acceptable to break downstream projects or not and thought I have to put more effort not to break them.
