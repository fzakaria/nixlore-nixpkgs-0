From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mail-tlsa-check-exporter: init at 0-unstable-2025-06-12, nixos/prometheus-exporters/mail-tlsa-check: init
Date: Mon, 08 Jun 2026 22:37:41 +0000
Message-ID: <527698.rc3376749584@nixpkgs.nixlore.dev>
In-Reply-To: <527698.patch.cd65877bf57c@nixpkgs.nixlore.dev>
References: <527698@nixpkgs.nixlore.dev> <527698.patch.cd65877bf57c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527698#discussion_r3376749584
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mail-tlsa-check.nix b/nixos/modules/services/monitoring/prometheus/exporters/mail-tlsa-check.nix
> @@ -0,0 +1,151 @@
> [...]
> +              example = "imap.example.org";
> +            };
> +            port = mkOption {
> +              description = "The IMAP port to monitor";
> +              type = types.port;
> +              default = 143;
> +              example = 1143;
> +            };

```suggestion
            port = mkOption {
              description = ''
                The IMAP port to monitor
                
                ::: {.note}
                The exporter currently only supports explicit TLS (StartTLS), see <https://github.com/ietf-tools/mail-tlsa-check-exporter/issues/6>
                :::
              '';
              type = types.port;
              default = 143;
              example = 1143;
            };
```
