From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gpclient: 2.5.0 -> 2.5.1
Date: Fri, 19 Jun 2026 14:05:38 +0000
Message-ID: <485779.rc3442963424@nixpkgs.nixlore.dev>
In-Reply-To: <485779.patch.423aa922019e@nixpkgs.nixlore.dev>
References: <485779@nixpkgs.nixlore.dev> <485779.patch.423aa922019e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485779#discussion_r3442963424
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
> @@ -46,37 +46,49 @@ rustPlatform.buildRustPackage {
> [...]
>    ];
>  
>    postPatch = ''
> -    substituteInPlace crates/common/src/constants.rs \
> -      --replace-fail /usr/bin/gpauth ${gpauth}/bin/gpauth
>      substituteInPlace crates/openconnect/src/vpn_utils.rs \
> -      --replace-fail /usr/sbin/vpnc-script ${vpnc-scripts}/bin/vpnc-script
> -    substituteInPlace packaging/files/usr/share/applications/gpgui.desktop \

This is needed to register the callback for SAML authentication on Linux for the CLI usage.
