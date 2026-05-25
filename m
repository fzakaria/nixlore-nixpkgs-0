From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Mon, 25 May 2026 01:20:47 +0000
Message-ID: <496325.rc3295682894@nixpkgs.nixlore.dev>
In-Reply-To: <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r3295682894
X-GitHub-Login: mweinelt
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

I remember writing the registration script and its statefullness has been a PITA. 

Why do you want to keep it around? Managing labels via the config file works just fine. I have not looked into secret handling, is that it?

The duplication of options is also very unfortunate and I wouldn't want to lead users onto the deprecated options, because they are easier to find.
