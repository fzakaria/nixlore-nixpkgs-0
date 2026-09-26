From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi-endpoint: init at 1.0.4-20; nixos/unifi-endpoint: init
Date: Sat, 26 Sep 2026 10:55:11 +0000
Message-ID: <566483.rc4111157313@nixpkgs.nixlore.dev>
In-Reply-To: <566483.rc4111123752@nixpkgs.nixlore.dev>
References: <566483@nixpkgs.nixlore.dev> <566483.rc4111123752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566483#discussion_r4111157313
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/unifi-endpoint.nix b/nixos/modules/programs/unifi-endpoint.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +    package = lib.mkPackageOption pkgs "unifi-endpoint" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [
> +      cfg.package
> +      # Invoked by the app and its privileged helper.

Also, three of those are libraries (libsecret, libnotify, and glib) - does including them here actually do anything? 🤔
