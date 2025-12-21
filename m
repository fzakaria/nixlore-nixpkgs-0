From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qui: init service
Date: Sun, 21 Dec 2025 12:16:21 +0000
Message-ID: <472934.rc2637784544@nixpkgs.nixlore.dev>
In-Reply-To: <472934.patch.f0f48f018dc4@nixpkgs.nixlore.dev>
References: <472934@nixpkgs.nixlore.dev> <472934.patch.f0f48f018dc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472934#discussion_r2637784544
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qui.nix b/nixos/modules/services/torrent/qui.nix
> @@ -0,0 +1,121 @@
> [...]
> +        "network-online.target"
> +      ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        DynamicUser = true;

This looks mostly fine to me but I think it might interfere with QUI's ability to use external tools? I'd rather add an option for that. I'll check qui's docs and I'll give a proposal in a bit...

I say this because I've had this annoyance with Flood web UI where the NixOS module doesn't allow mediainfo to work by default. Would be nice if this works from the start here.
