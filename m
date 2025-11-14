From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ipa: fix proper hostname handling
Date: Fri, 14 Nov 2025 18:10:20 +0000
Message-ID: <461646.rc2528461041@nixpkgs.nixlore.dev>
In-Reply-To: <461646.rc2528456084@nixpkgs.nixlore.dev>
References: <461646@nixpkgs.nixlore.dev> <461646.rc2528456084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461646#discussion_r2528461041
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
> @@ -279,13 +282,13 @@ in
> [...]
>        };
>      };
>  
> -    networking.timeServers = singleton cfg.server;
> +    networking.timeServers = lib.singleton cfg.server;
>  
> -    security.pki.certificateFiles = singleton cfg.certificate;
> +    security.pki.certificateFiles = lib.singleton cfg.certificate;

Same as above, I did not change the implementation. If this is a problem, please handle this outside this PR. For me, this is just the lets encrypt ca.
