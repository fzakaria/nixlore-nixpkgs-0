From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jenkins: Apply hardening options
Date: Mon, 15 Dec 2025 06:41:08 +0000
Message-ID: <435751.rc2618161242@nixpkgs.nixlore.dev>
In-Reply-To: <435751.rc2518458227@nixpkgs.nixlore.dev>
References: <435751@nixpkgs.nixlore.dev> <435751.rc2518458227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435751#discussion_r2618161242
X-GitHub-Login: felixsinger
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

I don't see a reason why Jenkins should be able to access `/home` directories. That is considered bad practice and I think enabling this is good as is. If you really need this disabled, then I suggest to keep overriding it.
