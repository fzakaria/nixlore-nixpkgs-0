From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Thu, 25 Jun 2026 09:20:01 +0000
Message-ID: <527621.rc3473248591@nixpkgs.nixlore.dev>
In-Reply-To: <527621@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3473248591
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/matrix-authentication-service-upstream.nix b/nixos/tests/matrix/matrix-authentication-service-upstream.nix
> @@ -0,0 +1,535 @@
> [...]
> +          ${nodes.mas1.networking.primaryIPAddress} ${masDomain}
> +          ${nodes.dex1.networking.primaryIPAddress} ${dexDomain}
> +          ${nodes.hs1.networking.primaryIPAddress} ${synapseDomain}
> +        '';
> +
> +        environment.systemPackages =
> +          let
> +            sendTestMailStarttls = pkgs.writeScriptBin "send-testmail-starttls" ''

I know @skowalak is doing this already, but for the record, I don't think we need this part, that's already tested by the synapse test-case.
