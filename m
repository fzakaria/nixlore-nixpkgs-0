From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Headscale: PR #467811 breaks `dns.extra_records_path` usage
Date: Fri, 30 Jan 2026 03:12:26 +0000
Message-ID: <485185.c3821574807@nixpkgs.nixlore.dev>
In-Reply-To: <485185@nixpkgs.nixlore.dev>
References: <485185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485185#issuecomment-3821574807
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the default to null fixes the issue

```nix
extra_records = lib.mkOption {
  type = lib.types.nullOr (
    lib.types.listOf (
      lib.types.submodule {
        options = {
          name = lib.mkOption {
            type = lib.types.str;
            description = "DNS record name.";
            example = "grafana.tailnet.example.com";
          };
          type = lib.mkOption {
            type = lib.types.enum [
              "A"
              "AAAA"
            ];
            description = "DNS record type.";
            example = "A";
          };
          value = lib.mkOption {
            type = lib.types.str;
            description = "DNS record value (IP address).";
            example = "100.64.0.3";
          };
        };
      }
    )
  );
  default = null;
  description = ''
    Extra DNS records to expose to clients.
  '';
  example = ''
    [ {
      name = "grafana.tailnet.example.com";
      type = "A";
      example = "100.64.0.3";
    } ]
  '';
};
```
