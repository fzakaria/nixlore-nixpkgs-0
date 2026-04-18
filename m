From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fmd-server: create new module
Date: Sat, 18 Apr 2026 10:41:15 +0000
Message-ID: <504348.rc3105018330@nixpkgs.nixlore.dev>
In-Reply-To: <504348.rc3103893911@nixpkgs.nixlore.dev>
References: <504348@nixpkgs.nixlore.dev> <504348.rc3103893911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504348#discussion_r3105018330
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fmd-server.nix b/nixos/modules/services/misc/fmd-server.nix
> @@ -0,0 +1,197 @@
> [...]
> +    RegistrationToken: "${cfg.registration-token}"
> +    RemoteIpHeader: "X-Real-IP"
> +    UserIdLength: ${toString cfg.user-id-length}
> +    MaxSavedLoc: ${toString cfg.max-saved-loc}
> +    MaxSavedPic: ${toString cfg.max-saved-pic}
> +    ${
> +      if cfg.prometheus.enable then
> +        "MetricsAddrPort: \"${cfg.prometheus.address}:${cfg.prometheus.port}\""

Yes, I think so.  I'll change that.
