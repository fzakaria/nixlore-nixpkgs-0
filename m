From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gpclient: 2.5.0 -> 2.5.1
Date: Fri, 19 Jun 2026 14:04:29 +0000
Message-ID: <485779.rc3442957538@nixpkgs.nixlore.dev>
In-Reply-To: <485779.patch.423aa922019e@nixpkgs.nixlore.dev>
References: <485779@nixpkgs.nixlore.dev> <485779.patch.423aa922019e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485779#discussion_r3442957538
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
> @@ -46,37 +46,49 @@ rustPlatform.buildRustPackage {
> [...]
> -    substituteInPlace packaging/files/usr/share/applications/gpgui.desktop \
> -      --replace-fail /usr/bin/gpclient gpclient
> +      --replace-fail /etc/vpnc/vpnc-script ${vpnc-scripts}/bin/vpnc-script \
> +      --replace-fail /usr/libexec/gpclient/hipreport.sh $out/libexec/gpclient/hipreport.sh
> +
> +    substituteInPlace crates/common/src/constants.rs \
> +      --replace-fail /usr/bin/gpclient $out/bin/gpclient \
> +      --replace-fail /usr/bin/gpservice $out/bin/gpservice \

Since we don't depend on `gpservice` in the current packaging, it might be better to avoid this specific `--replace-fail`?
