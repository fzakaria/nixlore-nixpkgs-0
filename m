From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:31:27 +0000
Message-ID: <564752.rc4175180480@nixpkgs.nixlore.dev>
In-Reply-To: <564752@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175180480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/libdrop/default.nix b/pkgs/by-name/no/nordvpn/libdrop/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  # norddrop's build.rs falls back to `git rev-parse HEAD` for its version
> +  # string unless this is set; fetchFromGitHub doesn't keep .git, so `git`
> +  # would otherwise fail outright.
> +  env.LIBDROP_RELEASE_NAME = "v${finalAttrs.version}";
> +
> +  # only build the `norddrop` workspace member (the cdylib); other members
> +  # (drop-analytics, drop-transfer, ...) are its internal dependencies and
> +  # get pulled in transitively

```suggestion
  # only build the main library
```
