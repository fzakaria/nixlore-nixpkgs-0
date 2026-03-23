From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stirling-pdf.services.default: init modular service
Date: Mon, 23 Mar 2026 12:44:42 +0000
Message-ID: <502210.rc2974806730@nixpkgs.nixlore.dev>
In-Reply-To: <502210.rc2973324073@nixpkgs.nixlore.dev>
References: <502210@nixpkgs.nixlore.dev> <502210.rc2973324073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502210#discussion_r2974806730
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/service.nix b/pkgs/by-name/st/stirling-pdf/service.nix
> @@ -0,0 +1,213 @@
> [...]
> +              --prefix PATH : ${path} \
> +              ${
> +                lib.concatMapAttrsStringSep " " (name: value: "--set ${name} ${toString value}") cfg.environment
> +              } \
> +              ${lib.pipe cfg.environmentFiles [
> +                (builtins.map (name: "--run '. ${name}'"))
> +                (lib.concatStringsSep "\n")
> +              ]}

Thanks, will rethink the approach here. See what ghostunnel and others are doing.
