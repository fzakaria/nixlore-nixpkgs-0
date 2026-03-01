From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] man-pages: 6.16 -> 6.17, split outputs, add passthru test
Date: Sun, 01 Mar 2026 01:03:40 +0000
Message-ID: <490910.rc2868097859@nixpkgs.nixlore.dev>
In-Reply-To: <490910.rc2868070904@nixpkgs.nixlore.dev>
References: <490910@nixpkgs.nixlore.dev> <490910.rc2868070904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490910#discussion_r2868097859
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/man-pages/package.nix b/pkgs/by-name/ma/man-pages/package.nix
> @@ -6,15 +6,29 @@
> [...]
> +  # `man` is first: most people installing `man-pages` want man pages.
> +  # The binaries could be split to a seperate package (as upstream suggests),
> +  # but storing in a seperate not-installed-by-default output is easier,
> +  # and has a similar effect.
> +  outputs = [
> +    "man"
> +    "bin"
> +    "out" # asserted to be empty in installCheckPhase

I assume you meant to suggest I remove "bin" and the comment from "out". I have done so.
