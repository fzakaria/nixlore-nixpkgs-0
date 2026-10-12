From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minio: drop, minio-client: mark with knownVulnerabilities
Date: Mon, 12 Oct 2026 21:10:34 +0000
Message-ID: <572974.rc4252349381@nixpkgs.nixlore.dev>
In-Reply-To: <572974.rc4252182255@nixpkgs.nixlore.dev>
References: <572974@nixpkgs.nixlore.dev> <572974.rc4252182255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572974#discussion_r4252349381
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1228,11 +1227,6 @@ in
>      _module.args.testName = "ncps-custom-storage-local";
>      defaults.services.ncps.cache.storage.local = "/path/to/ncps";
>    };
> -  ncps-ha-pg-redis = runTest ./ncps-ha-pg-redis.nix;
> -  ncps-ha-pg-redis-cdc = runTest {
> -    imports = [ ./ncps-ha-pg-redis.nix ];
> -    defaults.services.ncps.cache.cdc.enabled = true;
> -  };

I'm completely fine with not removing those tests. I mainly choose that course of action because i didn't want to come by a broken piece of code and not handle it in some form.
And since reverting a dropped test seems quite simple i didn't want to take the chance that noone would look into it when i only do a mention and it would then possibly sit there forgotten about forever.
