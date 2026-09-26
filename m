From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpclient: fix missing gnused in vpnc-script wrapper
Date: Sat, 26 Sep 2026 00:05:21 +0000
Message-ID: <566994.rc4109472631@nixpkgs.nixlore.dev>
In-Reply-To: <566994.patch.d926e5429cf5@nixpkgs.nixlore.dev>
References: <566994@nixpkgs.nixlore.dev> <566994.patch.d926e5429cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566994#discussion_r4109472631
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
> @@ -141,6 +142,7 @@ rustPlatform.buildRustPackage {
>              coreutils
>              gawk
>              gnugrep
> +            gnused

This is definitely a good change. I looked at the script and looks like in some scenarios it may also execute `ps`. Should we also add `procps`? (`unixtools.ps`?)

There's also `gpclient-nm-hook` that also has a few tools not wrapped: `cat`, `rm`, `ps`, `grep`. If you'd like, you could wrap these too while at it.

But I don't insist. Let me know if you want to take care of these other unwrapped cases. If not, I can take care of them myself after we merge this patch.
