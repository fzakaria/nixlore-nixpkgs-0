From: "hpenney2" <hpenney2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slimetora: init at 1.5.3
Date: Mon, 07 Dec 2026 03:15:25 +0000
Message-ID: <593281.rc4820504245@nixpkgs.nixlore.dev>
In-Reply-To: <593281.rc4819214925@nixpkgs.nixlore.dev>
References: <593281@nixpkgs.nixlore.dev> <593281.rc4819214925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593281#discussion_r4820504245
X-GitHub-Login: hpenney2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimetora/package.nix b/pkgs/by-name/sl/slimetora/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    owner = "OCSYT";
> +    repo = "SlimeTora";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-x95UvFIDFDT9cMhIRSONnIBktEpzIZazCDENs9ESG00=";
> +  };
> +
> +  npmDepsHash = "sha256-Ob2LvAbp0lxmLC9HSRPvwi1TSgJUGmrvXlMFU0pXCLM=";
> +  nodejs = nodejs_22;

Anything newer causes node-gyp to fail to build, which I believe is because of the version of usocket that it depends on (fixed at https://github.com/jhs67/usocket/commit/9ad06f12eec10dc2ed21d9e23803f336195a56f9)
