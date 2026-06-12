From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noiz2sa: init at 0.52
Date: Fri, 12 Jun 2026 07:54:31 +0000
Message-ID: <526632.rc3401647689@nixpkgs.nixlore.dev>
In-Reply-To: <526632.patch.f7f750bb012d@nixpkgs.nixlore.dev>
References: <526632@nixpkgs.nixlore.dev> <526632.patch.f7f750bb012d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526632#discussion_r3401647689
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noiz2sa/package.nix b/pkgs/by-name/no/noiz2sa/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  pname = "noiz2sa";
> +  version = "0.52";
> +
> +  src = fetchurl {
> +    url = "https://abagames.sakura.ne.jp/windows/noiz2sa${
> +      lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
> +    }.zip";
> +    sha256 = "1z6z72wmz741lx8ql4w6667j3mazhav1i8a6i5qwrcw018a5k5wm";

```suggestion
    hash = lib.fakeHash;
```
Hash is preferred over sha256. Just build it one time to get the hash.
