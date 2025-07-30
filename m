From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Wed, 30 Jul 2025 23:00:19 +0000
Message-ID: <426875.rc2244020326@nixpkgs.nixlore.dev>
In-Reply-To: <426875@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2244020326
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,945 @@
> [...]
> +            RestrictSUIDSGID = true;
> +            ExecStart = "${lib.getExe cscli} --error hub update";
> +            ExecStartPost = "systemctl reload crowdsec.service";
> +          };
> +        };
> +
> +        crowdsec = {
> +          description = "CrowdSec is a free, modern & collaborative behavior detection engine, coupled with a global IP reputation network.";

```suggestion
          description = "CrowdSec agent";
```

This is intended to be the name of the service.

As-is, I’m getting 
```
systemd[1]: Failed to start CrowdSec is a free, modern & collaborative behavior detection engine, coupled with a global IP reputation network..
```
in my logs while setting this up to test.

The [upstream service definition][1] uses ‘Crowdsec agent', so doing the same will probably be the least surprising choice.

[1]: https://github.com/crowdsecurity/crowdsec/blob/76ea87c6bae9cdcbaec6fdb5f56962f64affb701/config/crowdsec.service
