From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Thu, 02 Apr 2026 05:25:03 +0000
Message-ID: <502388.rc3025968044@nixpkgs.nixlore.dev>
In-Reply-To: <502388.rc3025404153@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev> <502388.rc3025404153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#discussion_r3025968044
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,308 @@
> [...]
> +          ProtectKernelLogs = true;
> +          ProtectControlGroups = true;
> +          NoNewPrivileges = true;
> +          LockPersonality = true;
> +          RestrictRealtime = true;
> +          RestrictSUIDSGID = true;
> +          SystemCallArchitectures = "native";
> +

Added most of these to both services. For `otbr-web`, `DynamicUser` and `PrivateUsers` work fine since it has no special capability needs. For `otbr-agent`, I left those out (it needs real `CAP_NET_ADMIN`/`CAP_NET_RAW` in the host namespace for creating the Thread network interface and running iptables/ipset). `PrivateUsers` would map those away. Could revisit with integration testing.
