From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: enable more systemd sandboxing features for the services
Date: Sun, 26 Apr 2026 18:40:48 +0000
Message-ID: <488057.rc3143953018@nixpkgs.nixlore.dev>
In-Reply-To: <488057.rc3074634721@nixpkgs.nixlore.dev>
References: <488057@nixpkgs.nixlore.dev> <488057.rc3074634721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488057#discussion_r3143953018
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -42,6 +45,12 @@ let
>      RestrictNamespaces = true;
>      RestrictRealtime = true;
>      RestrictSUIDSGID = true;
> +    SystemCallFilter = [
> +      "@system-service"
> +      "~@privileged"
> +      "@chown"

Can't think of an Immich feature that needs this, and can't find any obvious reference to it in the code: https://github.com/search?q=repo%3Aimmich-app%2Fimmich%20%22chown%22&type=code

I agree with removing it
