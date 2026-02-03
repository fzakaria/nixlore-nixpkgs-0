From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] selinuxPackages: init; selinux (all): 3.8.1 -> 3.10; selinux-refpolicy: 2.20250213 -> 2.20250923; selinux-sandbox: 3.3 -> 3.10
Date: Tue, 03 Feb 2026 15:19:13 +0000
Message-ID: <485821.rc2759612564@nixpkgs.nixlore.dev>
In-Reply-To: <485821.patch.f9a2e0161171@nixpkgs.nixlore.dev>
References: <485821@nixpkgs.nixlore.dev> <485821.patch.f9a2e0161171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485821#discussion_r2759612564
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/selinux-sandbox/package.nix b/pkgs/by-name/se/selinux-sandbox/package.nix
> @@ -10,26 +10,24 @@
> [...]
> -    url = "${se_url}/${version}/selinux-sandbox-${version}.tar.gz";
> -    sha256 = "0rw8pxfqhl6ww4w31fbf4hi3zilh1n3b1rfjm7ra76mm78wfyylj";
> +    url = "${finalAttrs.se_url}/${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-4r0T4YT3IYFVoz6pQygdAvRBwpcQQBW+69/G2Npv9cM=";
>    };
>  
> -  nativeBuildInputs = [ wrapPython ];
> +  nativeBuildInputs = [ python3.pkgs.wrapPython ];

Is this going to mess up cross compilation?
