From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Fri, 24 Apr 2026 15:02:38 +0000
Message-ID: <506150.rc3138554398@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3114475784@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3114475784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3138554398
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  executableName = mpm-unwrapped.meta.mainProgram;
> +  runScript = lib.getExe mpm-unwrapped;
> +
> +  targetPkgs =
> +    pkgs: with pkgs; [
> +      pam
> +      zlib
> +    ];

I'm not sure what you mean exactly.
However, I recall my initial implementation looked like this:
```nix
# package.nix
{
...,
pam,
zlib
}:
...
 targetPkgs =
    _: [
      pam
      zlib
    ];
...
```
I changed it based on other reviewers' examples.

Should I change it back?
