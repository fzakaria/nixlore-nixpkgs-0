From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Mon, 20 Apr 2026 22:31:12 +0000
Message-ID: <494870.rc3114027013@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3114027013
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/policy-service.nix b/nixos/modules/services/backup/kopia/policy-service.nix
> @@ -0,0 +1,273 @@
> [...]
> +            }
> +            {
> +              flag = "add-dot-ignore";
> +              values = p.files.ignoreDotFiles;
> +            }
> +          ];
> +
> +          # Single dispatcher: null → skip, bool → boolToString, else → toString

Is there a way to set 'unset'? Since null skips, that means you can't specify the equivalent of null explicitly

Since kopia policies fall back to the more general policy (eg. looking up the global policy when local doesnt specify a value), having an explicit 'unset' value would be useful.

Also this will likely cause unexpected behavior if someone sets a flag, then removes it later, expecting it to reset
