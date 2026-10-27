From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omniroute: init at 3.8.53, add nixos module
Date: Tue, 27 Oct 2026 20:31:06 +0000
Message-ID: <548454.rc4393799276@nixpkgs.nixlore.dev>
In-Reply-To: <548454.rc4392996578@nixpkgs.nixlore.dev>
References: <548454@nixpkgs.nixlore.dev> <548454.rc4392996578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548454#discussion_r4393799276
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/omniroute.nix b/nixos/modules/services/web-apps/omniroute.nix
> @@ -0,0 +1,129 @@
> [...]
> +            };
> +            OMNIROUTE_SHOW_LOG = lib.mkOption {
> +              type = lib.types.str;
> +              default = "1";
> +              description = ''
> +                Whether to expose the service logs to the system journal.
> +              '';
> +            };

The other options of omniroute are inconsistent in how booleans are represented. Sometimes 1/0, other times false/true. So I find it correct to use a bool here, it deviates from upstream's mixed usage. I go with your suggestion, but am not 100% certain.
