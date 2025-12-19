From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Fri, 19 Dec 2025 15:42:09 +0000
Message-ID: <463029.rc2635492360@nixpkgs.nixlore.dev>
In-Reply-To: <463029.rc2631226640@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.rc2631226640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2635492360
X-GitHub-Login: raboof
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

I considered that, but it's kinda tricky because the return value is different: `run` produces a `CompletedProcess` while `Popen` returns a `Popen` object. We need both, since some instances of `run_wrapper` want to see the exitcode (which `Popen` cannot provide) while for background process we want to be able to terminate them. I didn't see an elegant way to support both of these in a single method with a `background` parameter. Do you have any good recommendations?
