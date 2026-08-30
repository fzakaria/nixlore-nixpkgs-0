From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add comment explaining expiration date
Date: Sun, 30 Aug 2026 22:49:29 +0000
Message-ID: <558172.rc3890761252@nixpkgs.nixlore.dev>
In-Reply-To: <558172.patch.e17fda833c62@nixpkgs.nixlore.dev>
References: <558172@nixpkgs.nixlore.dev> <558172.patch.e17fda833c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558172#discussion_r3890761252
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -197,6 +197,7 @@ stdenv.mkDerivation (finalAttrs: {
>    env = {
>      ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
>      SIGNAL_ENV = "production";
> +    # Signal hardcodes a expiration date for releases, to not let you send messages from versions older than 90 days.

```suggestion
    # Signal enforces that builds expire 90 days after the last source code change to disallow sending messages from older versions.
    # We explicitly set the source-changed date to match the corresponding upstream release date; without this, upstream build scripts would attempt to call `git` for this information and fail.
```

There's probably a more succinct way to say this but it should be clear that we _have_ to set this envvar, if we're going to bother writing a comment about it.
