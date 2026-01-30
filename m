From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/oci-containers:_set_Restart_to_on-failure?= =?utf-8?q?_when_autoStart_is_dis=E2=80=A6?=
Date: Fri, 30 Jan 2026 23:22:43 +0000
Message-ID: <485421.rc2748353537@nixpkgs.nixlore.dev>
In-Reply-To: <485421.patch.f32dc452c8f2@nixpkgs.nixlore.dev>
References: <485421@nixpkgs.nixlore.dev> <485421.patch.f32dc452c8f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485421#discussion_r2748353537
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -536,7 +536,7 @@ let
>          ExecStartPre = [ "${preStartScript}/bin/pre-start" ];
>          TimeoutStartSec = 0;
>          TimeoutStopSec = 120;
> -        Restart = "always";
> +        Restart = if container.autoStart then "always" else "on-failure";

Is setting this to "always" actually necessary for `autoStart` to do its job? If yes, then this needs a comment explaining why. If not, then I'd suggest just simplifying the code:


```suggestion
        Restart = "on-failure";
```

IMHO, "on-failure" seems like a more sane default anyways.
