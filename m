From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jenkins: Apply hardening options
Date: Wed, 12 Nov 2025 14:09:42 +0000
Message-ID: <435751.rc2518458227@nixpkgs.nixlore.dev>
In-Reply-To: <435751.patch.53aeea03a880@nixpkgs.nixlore.dev>
References: <435751@nixpkgs.nixlore.dev> <435751.patch.53aeea03a880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435751#discussion_r2518458227
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
> @@ -254,6 +254,33 @@ in
> [...]
> +        # MemoryDenyWriteExecute = false;   Breaks execution;
> +        NoNewPrivileges = true;
> +        PrivateDevices = true;
> +        PrivateMounts = true;
> +        PrivateTmp = true;
> +        ProtectClock = true;
> +        ProtectControlGroups = true;
> +        ProtectHome = true;

@felixsinger This one breaks service start with non-default home `services.jenkins.home = "/home/jenkins"`:
```
rm: cannot remove '/home/jenkins/war': Permission denied
```
