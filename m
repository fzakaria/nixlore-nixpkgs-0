From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Wed, 24 Dec 2025 12:21:53 +0000
Message-ID: <440052.rc2645581805@nixpkgs.nixlore.dev>
In-Reply-To: <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2645581805
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/concourse/web.nix b/nixos/modules/services/continuous-integration/concourse/web.nix
> @@ -0,0 +1,216 @@
> [...]
> +          RestrictRealtime = true;
> +          RestrictSUIDSGID = true;
> +          PrivateMounts = true;
> +          # System Call Filtering
> +          SystemCallArchitectures = "native";
> +          SystemCallFilter = "~@clock @privileged @cpu-emulation @debug @keyring @module @mount @obsolete @raw-io @reboot @setuid @swap";
> +        };
> +        environment = {

right here i think it would be better to use freeform type in option definitions and annotate required fields so users can do

```nix
services.concourse.web.settings = {
  bind_port = ...;
  peer_address = ...;
  postgres_port = ...;
};
```

and the lower (or upper) case names are mapped to `CONCOURSE_...` knob
