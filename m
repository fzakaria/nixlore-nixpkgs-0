From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Mon, 28 Sep 2026 11:51:15 +0000
Message-ID: <505237.rc4121806297@nixpkgs.nixlore.dev>
In-Reply-To: <505237.rc4119319743@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.rc4119319743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4121806297
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-common/package.nix b/pkgs/by-name/gz/gz-common/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +      # Timing-sensitive under Nix build load
> +      "INTEGRATION_encoder_timing"
> +      "UNIT_WorkerPool_TEST"
> +      # Signal handling is unreliable in the Nix sandbox
> +      "UNIT_SignalHandler_TEST"
> +    ];
> +
> +    doCheck = true;

In fact, it's not. O.O https://nixos.org/manual/nixpkgs/stable/#opt-doCheckByDefault I wonder why. shouldn't `true` be the default? Seems unreasonable for me.
