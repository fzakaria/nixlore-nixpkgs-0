From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services: add some generalization options
Date: Fri, 10 Jul 2026 16:17:05 +0000
Message-ID: <535695.rc3560383840@nixpkgs.nixlore.dev>
In-Reply-To: <535695.rc3560313458@nixpkgs.nixlore.dev>
References: <535695@nixpkgs.nixlore.dev> <535695.rc3560313458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535695#discussion_r3560383840
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -49,6 +50,51 @@ in
> [...]
> +      };
>      };
> +
> +    notificationProtocol = mkOption {
> +      type = types.enum [
> +        "none"
> +        "systemd"
> +        "s6"

Although that would make it annoying to specify portable modules. If the service supports both protocols, it would needs conditionals on both just to stop offending the `enum` type check when loaded into a service manager that is unaware of the other.
