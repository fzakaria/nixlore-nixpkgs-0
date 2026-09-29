From: "KellanStevens" <KellanStevens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi-endpoint: init at 1.0.4-20; nixos/unifi-endpoint: init
Date: Tue, 29 Sep 2026 19:13:05 +0000
Message-ID: <566483.rc4137336011@nixpkgs.nixlore.dev>
In-Reply-To: <566483.rc4111123752@nixpkgs.nixlore.dev>
References: <566483@nixpkgs.nixlore.dev> <566483.rc4111123752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566483#discussion_r4137336011
X-GitHub-Login: KellanStevens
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

A wrapper can't work here. The helper runs as root through pkexec, which resets PATH, so the binaries look for tools in fixed places like /run/current-system/sw/bin. The executables can't be wrapped either, because the daemon checks the GUI's real path.

The three libraries are there for their commands: secret-tool, notify-send and gio. I switched them to lib.getBin with a comment for each.
