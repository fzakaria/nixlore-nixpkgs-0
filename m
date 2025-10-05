From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Sun, 05 Oct 2025 13:10:53 +0000
Message-ID: <438725.rc2404478649@nixpkgs.nixlore.dev>
In-Reply-To: <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r2404478649
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlantis.nix b/nixos/modules/services/web-apps/atlantis.nix
> @@ -0,0 +1,114 @@
> [...]
> +          atlantis-url = "https://atlantis.example.com";
> +          gh-user = "github_user";
> +          gh-token = "github_token";
> +          gh-webhook-secret = "webhook_secret";
> +          repo-allowlist = "github.com/yourorg/yourrepo";
> +          default-tf-version = "1.12.2";
> +        }
> +      '';

No need for this to be a literal expression when not referring to stuff like `lib`, `pkgs` or `config`.

```suggestion
      example = {
        atlantis-url = "https://atlantis.example.com";
        gh-user = "github_user";
        gh-token = "github_token";
        gh-webhook-secret = "webhook_secret";
        repo-allowlist = "github.com/yourorg/yourrepo";
        default-tf-version = "1.12.2";
      };
```
