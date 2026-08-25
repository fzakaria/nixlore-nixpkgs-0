From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Tue, 25 Aug 2026 13:19:34 +0000
Message-ID: <550046.rc3853362929@nixpkgs.nixlore.dev>
In-Reply-To: <550046.patch.24673210d004@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.patch.24673210d004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3853362929
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/greenlight.nix b/nixos/modules/services/web-apps/greenlight.nix
> @@ -0,0 +1,584 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    assertions = [
> +      {
> +        assertion = !isRedisUnixSocket -> cfg.redis.port != 0;
> +        message = ''
> +          `services.dawarich.redis.port` needs to be configured if `services.dawarich.redis.host` is not a unix socket.

incorrect assertion message

maybe you copied the implementation from dawarich? ;)
