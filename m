From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.1.0-unstable-2026-09-16
Date: Fri, 23 Oct 2026 12:05:26 +0000
Message-ID: <506626.rc4359318827@nixpkgs.nixlore.dev>
In-Reply-To: <506626.patch.b5ff83e0a2ac@nixpkgs.nixlore.dev>
References: <506626@nixpkgs.nixlore.dev> <506626.patch.b5ff83e0a2ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506626#discussion_r4359318827
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/intel-lpmd.nix b/nixos/modules/services/hardware/intel-lpmd.nix
> @@ -0,0 +1,128 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    environment.etc = lib.mapAttrs' (name: path: {

As of Apr. 2026, commit https://github.com/intel/intel-lpmd/commit/e66a887c6f9abdbe6ce20197ce8b0d15ec40c669 is merged upstream

Which allows us to use `intel_lpmd --config any_file_you_want.xml`, this option should be added to this recipe
