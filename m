From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services: add some generalization options
Date: Fri, 10 Jul 2026 16:05:04 +0000
Message-ID: <535695.rc3560313458@nixpkgs.nixlore.dev>
In-Reply-To: <535695.patch.aae4936e0734@nixpkgs.nixlore.dev>
References: <535695@nixpkgs.nixlore.dev> <535695.patch.aae4936e0734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535695#discussion_r3560313458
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

To address @KiaraGrouwstra's concern, we could remove `"s6"` and move the declaration of `"systemd"` being valid to the systemd module.

An s6 integration can similarly extend the enum on its own using type merging
