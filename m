From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulletty: 0.2.2 -> 0.3.0
Date: Mon, 17 Aug 2026 17:32:41 +0000
Message-ID: <552508.rc3797561013@nixpkgs.nixlore.dev>
In-Reply-To: <552508.rc3797449420@nixpkgs.nixlore.dev>
References: <552508@nixpkgs.nixlore.dev> <552508.rc3797449420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552508#discussion_r3797561013
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bulletty/package.nix b/pkgs/by-name/bu/bulletty/package.nix
> @@ -10,27 +11,40 @@
> [...]
> +
> +  # Upstream test binds a localhost TCP listener
> +  __darwinAllowLocalNetworking = true;
> +  sandboxProfile = ''
> +    (allow mach-lookup
> +     (global-name "com.apple.FSEvents")
> +     (com.apple.SystemConfiguration.configd)
> +  '';

no problem, you would also need the following

```suggestion
  sandboxProfile = ''
    (allow mach-lookup
     (global-name "com.apple.FSEvents")
     (global-name "com.apple.SystemConfiguration.configd"))
  '';
```
