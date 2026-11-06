From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 06 Nov 2026 10:44:01 +0000
Message-ID: <579760.rc4491573661@nixpkgs.nixlore.dev>
In-Reply-To: <579760.rc4407145832@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.rc4407145832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4491573661
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/identity.nix b/nixos/modules/system/service/systemd/identity.nix
> @@ -0,0 +1,231 @@
> [...]
> +        # exactly that one definition, so other modules cannot override it.
> +        # Like nixops4's resource paths (`absoluteMemberPath`), the path is a
> +        # list of attribute names, to avoid dash ambiguity.
> +        absoluteServicePath = mkOption {
> +          type = types.listOf types.str;
> +          internal = true;
> +          readOnly = true;
> +        };

I have plans after this pr to re-organize `lib/services` to `lib/portable`. So would `lib/services/service.nix` be okay for this?
