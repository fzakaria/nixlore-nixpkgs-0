From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdudaemon: init at 1.1.1
Date: Wed, 22 Apr 2026 08:19:32 +0000
Message-ID: <499230.rc3122511687@nixpkgs.nixlore.dev>
In-Reply-To: <499230.rc3122359411@nixpkgs.nixlore.dev>
References: <499230@nixpkgs.nixlore.dev> <499230.rc3122359411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499230#discussion_r3122511687
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pdudaemon.nix b/nixos/modules/services/hardware/pdudaemon.nix
> @@ -0,0 +1,144 @@
> [...]
> +          "@system-service"
> +          "~@privileged"
> +          "~@resources"
> +        ];
> +      };
> +
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ];

If we switched to the passive network.target, we'd drop this.
For the active network-online target this line is correct.
@herbetom  Please mark this as resolved, if you agree.
