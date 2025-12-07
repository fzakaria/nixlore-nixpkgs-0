From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arjun: 2.2.7 -> 2.2.7-unstable-2025-02-20
Date: Sun, 07 Dec 2025 21:26:50 +0000
Message-ID: <460451.rc2596617980@nixpkgs.nixlore.dev>
In-Reply-To: <460451.rc2513720677@nixpkgs.nixlore.dev>
References: <460451@nixpkgs.nixlore.dev> <460451.rc2513720677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460451#discussion_r2596617980
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arjun/package.nix b/pkgs/by-name/ar/arjun/package.nix
> @@ -32,7 +32,7 @@ python3.pkgs.buildPythonApplication rec {
>    meta = {
>      description = "HTTP parameter discovery suite";
>      homepage = "https://github.com/s0md3v/Arjun";
> -    changelog = "https://github.com/s0md3v/Arjun/blob/${version}/CHANGELOG.md";
> +    changelog = "https://github.com/s0md3v/Arjun/blob/2.2.7/CHANGELOG.md";

I think `src.rev` can be always used for this. (A few months ago it caused problems when only `tag` was set, but now `tag` also sets `rev`.)

```nix
    changelog = "https://github.com/s0md3v/Arjun/blob/${src.rev}/CHANGELOG.md";
```

Don't forget to add back `rec` :)
