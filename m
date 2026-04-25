From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Sat, 25 Apr 2026 09:27:44 +0000
Message-ID: <512018.rc3141760741@nixpkgs.nixlore.dev>
In-Reply-To: <512018.rc3141751230@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.rc3141751230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3141760741
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -314,6 +314,34 @@ in
> [...]
> +          '';
> +
> +          config = lib.mkIf config.system.tools.nixos-rebuild.enableRun0Elevation {
> +            assertions = [
> +              {
> +                assertion = config.security.polkit.enable;
> +                message = "system.tools.nixos-rebuild.enableRun0Elevation requires security.polkit.enable";
> +              }

But this option is already opt-in, I think if someone wants to enable it they probably want to make sure it works. They can still manually disable `polkit` with `security.polkit.enable = lib.mkForce false` if they really want it.
