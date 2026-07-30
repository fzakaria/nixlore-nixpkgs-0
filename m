From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg, nixos/gnupg: refactor, use upstream units
Date: Thu, 30 Jul 2026 06:24:00 +0000
Message-ID: <546974.rc3680467298@nixpkgs.nixlore.dev>
In-Reply-To: <546974.rc3671706736@nixpkgs.nixlore.dev>
References: <546974@nixpkgs.nixlore.dev> <546974.rc3671706736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546974#discussion_r3680467298
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -111,100 +111,36 @@ in
> [...]
> -        Service = "gpg-agent.service";
> -        SocketMode = "0600";
> -        DirectoryMode = "0700";
> -      };
> +      # socketConfig = {
> +      #   ExecStartPre = [ "" ];
> +      #   ExecStartPost = [ "" ];
> +      # };

currently decided to leave it in, cuz it works + the distros using FreePG patches also use those as is
