From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fmd-server: create new module
Date: Fri, 17 Apr 2026 23:36:11 +0000
Message-ID: <504348.rc3103893911@nixpkgs.nixlore.dev>
In-Reply-To: <504348.patch.92171f0f0236@nixpkgs.nixlore.dev>
References: <504348@nixpkgs.nixlore.dev> <504348.patch.92171f0f0236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504348#discussion_r3103893911
X-GitHub-Login: HritwikSinghal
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

would `''MetricsAddrPort: "${cfg.prometheus.address}:${toString cfg.prometheus.port}"''` be better?
