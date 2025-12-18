From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Thu, 18 Dec 2025 14:03:33 +0000
Message-ID: <463029.rc2631226640@nixpkgs.nixlore.dev>
In-Reply-To: <463029.patch.385085d8f016@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.patch.385085d8f016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2631226640
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
> @@ -102,6 +103,75 @@ def cleanup_ssh() -> None:
> [...]
> +    )
> +
> +    if r.stdin and process_input:
> +        r.stdin.write(process_input)
> +        r.stdin.write("\n")
> +        r.stdin.close()
> +
> +    return r

This code should not duplicate `run_wrapper`. Either add the new functionality directly in the `run_wrapper` behind a `background: bool = False` parameter or at least extract the funcionality in common between the 2 functions in helper functions.
