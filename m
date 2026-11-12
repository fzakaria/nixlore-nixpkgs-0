From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Thu, 12 Nov 2026 19:35:17 +0000
Message-ID: <569488.rc4555379699@nixpkgs.nixlore.dev>
In-Reply-To: <569488.rc4551736238@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.rc4551736238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4555379699
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/contracts/definitions/file-secrets.nix b/lib/contracts/definitions/file-secrets.nix
> @@ -0,0 +1,83 @@
> [...]
> +        };
> +      };
> +
> +      response = mkOption {
> +        description = "Response of the file secrets contract: the provider states where the file is.";
> +        type = types.submodule {
> +          options = {
> +            path = mkOption {

i agree a better abstraction for `LoadCredential` would be a [systemd credential shaped thing accepting either](https://github.com/NixOS/nixpkgs/compare/master...KiaraGrouwstra:nixpkgs:contract-credentials) - but fixing secret isn't the point of this PR, so i'd like to outscope that to maybe a follow-up, as it's just demonstrating the mechanism here
