From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] somo: 1.1.0 -> 1.3.0
Date: Fri, 05 Sep 2025 13:18:25 +0000
Message-ID: <439590.rc2325080667@nixpkgs.nixlore.dev>
In-Reply-To: <439590.rc2319977497@nixpkgs.nixlore.dev>
References: <439590@nixpkgs.nixlore.dev> <439590.rc2319977497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439590#discussion_r2325080667
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/somo/package.nix b/pkgs/by-name/so/somo/package.nix
> @@ -4,22 +4,28 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-e3NrEfbWz6h9q4TJnn8jnRmMJbeaEc4Yo3hFlaRLzzQ=";
> +  cargoHash = "sha256-xlAdEo11UV1Y49D1LjxH5Oykf/RUoe1w6ZcQpGhfqkk=";
> +
> +  postPatch = ''
> +    substituteInPlace src/services.rs \
> +      --replace-fail '"/etc/services"' '"${iana-etc}/etc/services"'

I think simply using `iana-etc` is reasonable in the nixpkgs context, but I am not 100% confident.
The upstream pull request's main purpose is to get IANA-defined service names.
For this, using `iana-etc` seems stable and appropriate.
On the other hand, the pull request also notes the author's plan to support user-defined service maps.

>Future improvements
Support for user-defined service maps (e.g., from /etc/services or custom JSON, or even fetching from [List of TCP and UDP port numbers](https://www.wikiwand.com/en/articles/List_of_TCP_and_UDP_port_numbers))

https://github.com/theopfr/somo/pull/67#issue-3308595451

I will disable the failing tests for now. Thanks for the catch. :+1: 

And I'll also disable all tests for this package, similar to the upstream. This is because related features and their tests might be added and updated in future versions.
