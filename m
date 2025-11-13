From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.nginx.sso: use 'LoadCredential'
Date: Thu, 13 Nov 2025 08:42:23 +0000
Message-ID: <460305.rc2522348528@nixpkgs.nixlore.dev>
In-Reply-To: <460305.patch.513678ee6054@nixpkgs.nixlore.dev>
References: <460305@nixpkgs.nixlore.dev> <460305.patch.513678ee6054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460305#discussion_r2522348528
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/nginx-sso.nix b/nixos/modules/services/security/nginx-sso.nix
> @@ -9,6 +9,9 @@ let
>    cfg = config.services.nginx.sso;
>    format = pkgs.formats.yaml { };
>    configPath = "/var/lib/nginx-sso/config.yaml";

Not directly related to your change, but this should probably be changed to `/run/nginx-sso/config.yaml`. Otherwise, the secret values will be stored on disk in that file
