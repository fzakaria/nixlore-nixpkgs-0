From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Fri, 19 Dec 2025 15:45:56 +0000
Message-ID: <463029.rc2635502785@nixpkgs.nixlore.dev>
In-Reply-To: <463029.rc2631226640@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.rc2631226640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2635502785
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

Huh... I see, that makes sense.

There is one way to do it using overloads: https://typing.python.org/en/latest/spec/overload.html. I am not sure if I prefer this way or not though.
