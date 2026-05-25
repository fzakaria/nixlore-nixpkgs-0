From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Mon, 25 May 2026 14:43:36 +0000
Message-ID: <496325.rc3298744286@nixpkgs.nixlore.dev>
In-Reply-To: <496325.rc3295682894@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.rc3295682894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r3298744286
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,417 @@
> [...]
> +                          --config ${configFile}
> +
> +                        printf '%s' "$LABELS_WANTED_HASH" > "$LABELS_FILE"
> +                      fi
> +                    '';
> +                  }
> +                ))
> +              ];

Equally powerful, maybe, but they require pre registering and hardcoding both uuid and token into the config. The server owns uuid allocation.

Take the tests as an example, which I did not port to the new config. In order to test the new config type, we'd need to register a runner, then maybe run a sql to update the uuid to what's in the hardcoded config.

If this is fine with you, I can understand, but I think this is a bad design and plan to move to another alternative before registration tokens are retired.
