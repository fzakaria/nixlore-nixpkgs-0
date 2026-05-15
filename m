From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 15 May 2026 09:08:11 +0000
Message-ID: <446307.c4458488029@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4458488029
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Firstly I noticed that when using the newest package from nixpkgs, the module tries to access notification dummy during the setup, but it is not there?
I first tried to use the package from your PR, but that was incompatible with the newer policies/rules, so I then ended up with a hack to make it think that the notification dummy executable exists.

@1randomguy it's also fixed in my PR. As you can see [here](https://github.com/NixOS/nixpkgs/pull/446307/changes#diff-dc414b279915b28c791298905e5e48892963b95c850d53d9ecc4cea2a2759c38) the `crowdsec` package also got updated. You need to use that package as well.

> Also it wouldn't auto register at the online api and save the credentials unless I added:
settings.config.api.server.online_client.credentials_path = "/var/lib/crowdsec/data/online_api_credentials.yaml";

Yes. That's expected.
