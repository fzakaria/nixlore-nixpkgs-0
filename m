From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omniroute: init at 3.8.53, add nixos module
Date: Thu, 08 Oct 2026 14:41:10 +0000
Message-ID: <548454.rc4220376379@nixpkgs.nixlore.dev>
In-Reply-To: <548454.rc4216772148@nixpkgs.nixlore.dev>
References: <548454@nixpkgs.nixlore.dev> <548454.rc4216772148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548454#discussion_r4220376379
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/omniroute.nix b/nixos/modules/services/web-apps/omniroute.nix
> @@ -0,0 +1,129 @@
> [...]
> +          "~cgroup"
> +          "~ipc"
> +        ];
> +        CapabilityBoundingSet = null;
> +        LockPersonality = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [
> +          # @privileged and @mount are required for the chromium-internal sandbox

The `@privileged` syscalls are allowed despite not explicitly listed here. I guess because they are part of the `@system-service` group.
