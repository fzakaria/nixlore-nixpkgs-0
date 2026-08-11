From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreqos: init at 2.2
Date: Tue, 11 Aug 2026 17:02:50 +0000
Message-ID: <549846.rc3760049275@nixpkgs.nixlore.dev>
In-Reply-To: <549846.rc3759910990@nixpkgs.nixlore.dev>
References: <549846@nixpkgs.nixlore.dev> <549846.rc3759910990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549846#discussion_r3760049275
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/libreqos.nix b/nixos/modules/services/networking/libreqos.nix
> @@ -0,0 +1,181 @@
> [...]
> +      description = "LibreQoS traffic shaping daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +      restartTriggers = [ configFile ];
> +      preStart = ''
> +        # prune links installed by previous package versions
> +        find "$STATE_DIRECTORY" -maxdepth 2 -lname '/nix/store/*/lib/libreqos*' -delete

for lqos.conf yes (see a few lines above)

but for state directory not really doable bc LibreQoS tried to mix mutable and immutable files under /var/lib/libreqos
