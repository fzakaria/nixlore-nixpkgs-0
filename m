From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qui: configure via environment variables
Date: Sat, 04 Jul 2026 15:37:25 +0000
Message-ID: <533995.rc3523432774@nixpkgs.nixlore.dev>
In-Reply-To: <533995.rc3454060621@nixpkgs.nixlore.dev>
References: <533995@nixpkgs.nixlore.dev> <533995.rc3454060621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533995#discussion_r3523432774
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qui.nix b/nixos/modules/services/torrent/qui.nix
> @@ -83,6 +132,18 @@ in
>                default = 7476;
>                description = "The port qui listens on.";
>              };
> +
> +            sessionSecretFile = mkOption {

Hmmm, valid points. I do agree that it's nice to have just one place to change it, and settings is the most logical place for that. So creating a breaking change for that is reasonable. `mkRenamedOptionModule` will give a warning so it's not that dramatic of a breaking change.

What do you think about the `LoadCredential` part. I have two thoughts:
- Leaving the `LoadCredential` logic in would make the transition quite smooth. Current setups get a warning from `mkRenamedOptionModule`, but can still keep the same path. But for other secret files the `LoadCredential` part is up to the user, like it is now. 
- If we remove the `LoadCredential` logic all secret file are handled the same. But it will require user intervention.

Whatever option we take, I think the `sessionSecretFile` description should contain some explanation about this.

Personally I think number 1 is the safest option. No user intervention is required and we don't introduce more changes than necessary.
