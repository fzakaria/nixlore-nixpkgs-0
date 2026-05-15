From: "1randomguy" <1randomguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 15 May 2026 09:05:22 +0000
Message-ID: <446307.c4458467426@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4458467426
X-GitHub-Login: 1randomguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, first of all thanks for all the work on this module!
I could get it to work with the following config: [https://github.com/1randomguy/nixconfig/blob/c42af0f1d76f6539d3a9ec41bf1b05593699c2ce/modules/nixos/homelab/services/crowdsec.nix](https://github.com/1randomguy/nixconfig/blob/c42af0f1d76f6539d3a9ec41bf1b05593699c2ce/modules/nixos/homelab/services/crowdsec.nix)

Firstly I noticed that when using the newest package from nixpkgs, the module tries to access notification dummy during the setup, but it is not there?
I first tried to use the package from your PR, but that was incompatible with the newer policies/rules, so I then ended up with a hack to make it think that the notification dummy executable exists.

Also it wouldn't auto register at the online api and save the credentials unless I added:
`settings.config.api.server.online_client.credentials_path =
          "/var/lib/crowdsec/data/online_api_credentials.yaml";`
