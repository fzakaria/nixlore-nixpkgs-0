From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zellij: add service
Date: Wed, 19 Aug 2026 17:12:20 +0000
Message-ID: <446117.rc3815153171@nixpkgs.nixlore.dev>
In-Reply-To: <446117.patch.cf216f1fa5c6@nixpkgs.nixlore.dev>
References: <446117@nixpkgs.nixlore.dev> <446117.patch.cf216f1fa5c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446117#discussion_r3815153171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/zellij.nix b/nixos/modules/services/misc/zellij.nix
> @@ -0,0 +1,134 @@
> [...]
> +      after = lib.lists.optional (options ? age && options.age.secrets != { }) "agenix.service";
> +      wantedBy = [ "default.target" ];
> +      script = ''
> +        zellij web --start \
> +          ${lib.strings.optionalString (null != cfg.web.ip) "--ip ${cfg.web.ip}"} \
> +          ${lib.strings.optionalString (null != cfg.web.port) "--port ${builtins.toString cfg.web.port}"} \
> +          ${lib.strings.optionalString (null != cfg.web.certificate) "--cert ${cfg.web.certificate}"} \
> +          ${lib.strings.optionalString (null != cfg.web.key) "--key ${cfg.web.key}"}

```suggestion
          ${lib.optionalString (null != cfg.web.ip) "--ip ${cfg.web.ip}"} \
          ${lib.optionalString (null != cfg.web.port) "--port ${builtins.toString cfg.web.port}"} \
          ${lib.optionalString (null != cfg.web.certificate) "--cert ${cfg.web.certificate}"} \
          ${lib.optionalString (null != cfg.web.key) "--key ${cfg.web.key}"}
```
