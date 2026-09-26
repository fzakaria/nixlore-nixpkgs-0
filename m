From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpclient: fix missing gnused in vpnc-script wrapper
Date: Sat, 26 Sep 2026 02:09:57 +0000
Message-ID: <566994.rc4109836834@nixpkgs.nixlore.dev>
In-Reply-To: <566994.rc4109592298@nixpkgs.nixlore.dev>
References: <566994@nixpkgs.nixlore.dev> <566994.rc4109592298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566994#discussion_r4109836834
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
> @@ -155,6 +159,17 @@ rustPlatform.buildRustPackage {
>      substituteInPlace $out/lib/NetworkManager/dispatcher.d/pre-down.d/gpclient.down \
>        --replace-fail /usr/bin/gpclient $out/bin/gpclient
>  
> +    # The dispatcher skips dotfiles, so the .gpclient-nm-hook-wrapped

Agreed. We can throw in an extra symlink layer if it becomes necessary
