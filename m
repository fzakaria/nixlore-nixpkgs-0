From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] rke2_1_31: mark as vulnerable due to EOL
Date: Wed, 10 Dec 2025 17:01:13 +0000
Message-ID: <469588.rc2607484582@nixpkgs.nixlore.dev>
In-Reply-To: <469588.rc2606737207@nixpkgs.nixlore.dev>
References: <469588@nixpkgs.nixlore.dev> <469588.rc2606737207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469588#discussion_r2607484582
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
> @@ -5,15 +5,19 @@ let
> [...]
> +        updateScript = [
> +          ./update-script.sh
> +          "31"
> +        ];
> +      }
> +    ) extraArgs).overrideAttrs
> +      {
> +        meta.knownVulnerabilities = [ "rke2_1_31 has reached end-of-life" ];

Good point
