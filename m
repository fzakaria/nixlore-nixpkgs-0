From: "mikaeladev" <mikaeladev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlinkhub: provision writable state and add NixOS service
Date: Fri, 25 Sep 2026 00:33:06 +0000
Message-ID: <566538.rc4099860904@nixpkgs.nixlore.dev>
In-Reply-To: <566538.patch.50444b5b11c6@nixpkgs.nixlore.dev>
References: <566538@nixpkgs.nixlore.dev> <566538.patch.50444b5b11c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566538#discussion_r4099860904
X-GitHub-Login: mikaeladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/openlinkhub.nix b/nixos/modules/services/hardware/openlinkhub.nix
> @@ -0,0 +1,40 @@
> [...]
> +      description = "OpenLinkHub device controller and WebUI";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        User = "openlinkhub";
> +        Group = "openlinkhub";
> +        StateDirectory = "openlinkhub";
> +        WorkingDirectory = "/var/lib/openlinkhub";

suggestion (not blocking): maybe a subdirectory of `XDG_RUNTIME_DIR` would be a better fit over state?

for example, `database` and company could be symlinked to `/etc/OpenLinkHub` while `web` & `static` could be symlinked to the store. this has the benefit of there not being any dangling symlinks in `/var/lib` if the module is disabled.
