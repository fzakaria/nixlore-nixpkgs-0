From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peerbanhelper: init at 9.2.3, add nixos module
Date: Thu, 18 Dec 2025 16:05:15 +0000
Message-ID: <471934.rc2631677103@nixpkgs.nixlore.dev>
In-Reply-To: <471934.patch.e17ab30da57e@nixpkgs.nixlore.dev>
References: <471934@nixpkgs.nixlore.dev> <471934.patch.e17ab30da57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471934#discussion_r2631677103
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/peerbanhelper.nix b/nixos/modules/services/networking/peerbanhelper.nix
> @@ -0,0 +1,160 @@
> [...]
> +      type = lib.types.attrsOf lib.types.str;
> +      default = { };
> +      example = {
> +        PBH_LOGLEVEL = "DEBUG";
> +        PBH_API_TOKEN = "secret";
> +      };
> +      description = ''
> +        Additional environment variables passed to the service.

The description could be more specific about what "PBH_API_TOKEN" is used for. Consider adding a note that this is sensitive information and should be managed securely (e.g., using agenix, sops-nix, or similar secret management tools).
```suggestion
        Additional environment variables passed to the PeerBanHelper service.

        In particular, ``PBH_API_TOKEN`` configures the API authentication token.
        This value is sensitive and should be managed securely using a secret
        management solution such as agenix, sops-nix, or a similar tool rather
        than being stored in plain text.
```
