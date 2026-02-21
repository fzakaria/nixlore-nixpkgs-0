From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: refactor substituters options
Date: Sat, 21 Feb 2026 11:47:11 +0000
Message-ID: <492722.rc2836115914@nixpkgs.nixlore.dev>
In-Reply-To: <492722.rc2836086979@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev> <492722.rc2836086979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722#discussion_r2836115914
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -274,6 +269,19 @@ in
> [...]
> +            "https://ci.guix.gnu.org"
> +            "https://bordeaux.guix.gnu.org"
> +            "https://berlin.guix.gnu.org"
> +          ];
> +          authorizedKeys = [
> +            "${cfg.package}/share/guix/ci.guix.gnu.org.pub"
> +            "${cfg.package}/share/guix/bordeaux.guix.gnu.org.pub"
> +            "${cfg.package}/share/guix/berlin.guix.gnu.org.pub"

yup, i saw it's a symlink in the source (but for some reason they get dereferenced during installation), and the cert issue is suspicious. will remove in a separate commit
