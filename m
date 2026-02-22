From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flyctl: 0.3.209 -> 0.4.15
Date: Sun, 22 Feb 2026 11:33:23 +0000
Message-ID: <473544.rc2837646584@nixpkgs.nixlore.dev>
In-Reply-To: <473544.patch.49229b4b762a@nixpkgs.nixlore.dev>
References: <473544@nixpkgs.nixlore.dev> <473544.patch.49229b4b762a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473544#discussion_r2837646584
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
> @@ -7,22 +7,23 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "superfly";
>      repo = "flyctl";
>      rev = "v${version}";
>      leaveDotGit = true;
> -    hash = "sha256-hzKKCwGTaz1MFQ1+F9piNBnaEDZJwJqoerR1c/uzSsQ=";
> +    hash = "sha256-0jHarrKDPr78RZYUKMzoPQ3gB1YTKbc+nOCCcY3hfVs=";

I get a hash mismatch:
```
error: hash mismatch in fixed-output derivation '/nix/store/4f0j00zbq7ww29ani3h2xf3ipd6z5pdv-source.drv':
         specified: sha256-0jHarrKDPr78RZYUKMzoPQ3gB1YTKbc+nOCCcY3hfVs=
            got:    sha256-b1s7ddtCpLyie/HUcExXq/wfjN49RuiHNXfq1Tj5GPg=
```

Possibly related to the `leaveDotGit = true` which is known to be problematic in that regard.
