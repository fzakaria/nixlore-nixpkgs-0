From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate-ff: drop
Date: Sun, 02 Nov 2025 04:13:31 +0000
Message-ID: <457684.rc2484177881@nixpkgs.nixlore.dev>
In-Reply-To: <457684.patch.b6004c3657d7@nixpkgs.nixlore.dev>
References: <457684@nixpkgs.nixlore.dev> <457684.patch.b6004c3657d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457684#discussion_r2484177881
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curl-impersonate/package.nix b/pkgs/by-name/cu/curl-impersonate/package.nix
> @@ -10,12 +10,10 @@ symlinkJoin rec {
>    name = "${pname}-${version}";
>  
>    paths = [
> -    passthru.curl-impersonate-ff
>      passthru.curl-impersonate-chrome
>    ];

This `symlinkJoin` becomes a bit silly with the removal of this package. Since `curl-impersonate-chrome` is actually a `curl-impersonate` that handles Firefox too, we should just drop this, move the `curl-impersonate-chrome` derivation into this `package.nix`, adjust its `pname` to drop `-chrome` and alias `curl-impersonate-chrome` to it.
