From: "ronnychevalier" <ronnychevalier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: enable more systemd sandboxing features for the services
Date: Mon, 27 Apr 2026 21:32:10 +0000
Message-ID: <488057.rc3150304687@nixpkgs.nixlore.dev>
In-Reply-To: <488057.rc3074634721@nixpkgs.nixlore.dev>
References: <488057@nixpkgs.nixlore.dev> <488057.rc3074634721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488057#discussion_r3150304687
X-GitHub-Login: ronnychevalier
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

Hmm if I added it might have been due to some issue I had when testing some features, but I'm not able to reproduce it yet and I did not add a comment at the time...

So you might be right, I'm gonna remove it.
