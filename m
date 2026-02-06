From: "akotro" <akotro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacetimedb: 1.11.3 -> 1.12.0
Date: Fri, 06 Feb 2026 14:52:49 +0000
Message-ID: <487408.rc2774553596@nixpkgs.nixlore.dev>
In-Reply-To: <487408.patch.2698f7085251@nixpkgs.nixlore.dev>
References: <487408@nixpkgs.nixlore.dev> <487408.patch.2698f7085251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487408#discussion_r2774553596
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
> @@ -14,20 +15,21 @@
> [...]
> +  version = "1.12.0";
>  
>    src = fetchFromGitHub {
>      owner = "clockworklabs";
>      repo = "spacetimedb";
> -    rev = "02449737ca3b29e7e39679fccbef541a50f32094";
> -    hash = "sha256-3e/uxyvxWsEpKV0ynDZ2rqLNIeuBtiG8EEoawswg+0o=";
> +    rev = "v${finalAttrs.version}";

The only issue with using the version tag here is that the commit is not set correctly.

```
$ ./result/bin/spacetime --version                                                                                                                                                                             
spacetime Path: /nix/store/zzfwiqn99xlh85gby2a0qyc8hk698gq6-spacetimedb-1.12.0/bin/spacetime
Commit: v1.12.0
spacetimedb tool version 1.12.0; spacetimedb-lib version 1.12.0;
```

I don't know how much we care about this though and on the other hand it does make bot auto-updating easier. Other than that, this looks good to me!
