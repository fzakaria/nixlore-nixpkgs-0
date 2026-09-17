From: "efficacy38" <efficacy38@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Thu, 17 Sep 2026 05:41:02 +0000
Message-ID: <494870.rc4033543218@nixpkgs.nixlore.dev>
In-Reply-To: <494870.rc3996885187@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.rc3996885187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r4033543218
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/web-service.nix b/nixos/modules/services/backup/kopia/web-service.nix
> @@ -0,0 +1,156 @@
> [...]
> +      lib.nameValuePair "kopia-web-${name}" {
> +        description = "Kopia web UI for ${name}";
> +        requires = [ "kopia-repository-${name}.service" ];
> +        after = [ "kopia-repository-${name}.service" ];
> +        wantedBy = [ "multi-user.target" ];
> +        environment = {
> +          KOPIA_CONFIG_PATH = "/var/lib/kopia/${name}/repository.config";
> +        };

I also add this environment var at new commit. It should be resolved.
