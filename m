From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mihomo: add missing permissions for TUN
Date: Tue, 22 Sep 2026 02:59:21 +0000
Message-ID: <526101.rc4068121183@nixpkgs.nixlore.dev>
In-Reply-To: <526101.patch.71af23eec27a@nixpkgs.nixlore.dev>
References: <526101@nixpkgs.nixlore.dev> <526101.patch.71af23eec27a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526101#discussion_r4068121183
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mihomo.nix b/nixos/modules/services/networking/mihomo.nix
> @@ -67,6 +67,25 @@ in
> [...]
> +          var actions = [
> +            "org.freedesktop.resolve1.revert",
> +            "org.freedesktop.resolve1.set-default-route",
> +            "org.freedesktop.resolve1.set-dns-servers",
> +            "org.freedesktop.resolve1.set-domains",
> +          ];
> +
> +          if (actions.indexOf(action.id) >= 0 && subject.user == "mihomo") {

Since we are now relying on a specific username, would it be better to turn off DynamicUser= for the service?
