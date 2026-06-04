From: "flashonfire" <flashonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Thu, 04 Jun 2026 11:16:22 +0000
Message-ID: <527621.rc3355561016@nixpkgs.nixlore.dev>
In-Reply-To: <527621.patch.0bb6415b550b@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev> <527621.patch.0bb6415b550b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3355561016
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,476 @@
> [...]
> +      wants = after;
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        User = "matrix-authentication-service";
> +        Group = "matrix-authentication-service";
> +        ExecStartPre = [
> +          (
> +            "+"

The config check command probably doesnt need to run as root ("+" prefix) ?
