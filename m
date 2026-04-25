From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Sat, 25 Apr 2026 09:21:14 +0000
Message-ID: <512018.rc3141754253@nixpkgs.nixlore.dev>
In-Reply-To: <512018.rc3141751230@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.rc3141751230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3141754253
X-GitHub-Login: r-vdp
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

Because not every user of nixos-rebuild will necessarily want polkit, I think. Like this it's opt-in.
