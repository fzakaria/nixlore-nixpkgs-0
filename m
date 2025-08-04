From: "datosh" <datosh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opkssh: init service
Date: Mon, 04 Aug 2025 15:36:16 +0000
Message-ID: <426493.rc2251856761@nixpkgs.nixlore.dev>
In-Reply-To: <426493.rc2247046649@nixpkgs.nixlore.dev>
References: <426493@nixpkgs.nixlore.dev> <426493.rc2247046649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426493#discussion_r2251856761
X-GitHub-Login: datosh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/opkssh/opkssh.nix b/nixos/modules/services/networking/opkssh/opkssh.nix
> @@ -0,0 +1,171 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    users.groups.${cfg.group} = { };
> +    users.users.${cfg.user} = {
> +      isSystemUser = true;
> +      description = "OpenPubkey OpenID Connect SSH User";
> +      group = cfg.group;
> +    };

In the linked document it states: "If DynamicUser is problematic consider making a `isSystemUser=true` user with the uid and gid unset and let NixOS pick dynamic persistent ids on activation."

So I guess what we are doing here is fine? and we do not need to add a static ID to the list..
