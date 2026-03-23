From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stirling-pdf.services.default: init modular service
Date: Mon, 23 Mar 2026 07:29:45 +0000
Message-ID: <502210.rc2973324073@nixpkgs.nixlore.dev>
In-Reply-To: <502210.patch.602b7e820e3a@nixpkgs.nixlore.dev>
References: <502210@nixpkgs.nixlore.dev> <502210.patch.602b7e820e3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502210#discussion_r2973324073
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

@ju1m I'd like your review on this wrapper, especially the security of the `--run` part.

- fyi this project is not part of nlnet or ngi
- this project is most likey unfree, https://github.com/NixOS/nixpkgs/pull/499612#discussion_r2971314014
- I am wrapping it like this as the enviornment files should ideally work even when systemd is not available.
  - This is a workaround until a real solution as planned in modular services tracking issue for environment vars is implemented. But is this the best workaround possible?
