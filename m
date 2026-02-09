From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elastic-agent
Date: Mon, 09 Feb 2026 17:03:40 +0000
Message-ID: <488750.rc2783621050@nixpkgs.nixlore.dev>
In-Reply-To: <488750.patch.864d2772e7cf@nixpkgs.nixlore.dev>
References: <488750@nixpkgs.nixlore.dev> <488750.patch.864d2772e7cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488750#discussion_r2783621050
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/elastic-agent.nix b/nixos/modules/services/monitoring/elastic-agent.nix
> @@ -0,0 +1,172 @@
> [...]
> +            };
> +            url = lib.mkOption {
> +              type = lib.types.str;
> +              description = "URL to enroll Agent into Fleet";
> +            };
> +          };
> +        };
> +      };

overengineering, you can just nest the attrs
```suggestion
      enrollInFleet =
            enable = lib.mkEnableOption "Enroll Agent in Fleet";
            enrollmentToken = lib.mkOption {
              type = lib.types.str;
              description = "Enrollment token to use to enroll Agent into Fleet";
            };
            url = lib.mkOption {
              type = lib.types.str;
              description = "URL to enroll Agent into Fleet";
          };
```
(will need a formatter polish)
