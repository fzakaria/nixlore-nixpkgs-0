From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minio: drop, minio-client: mark with knownVulnerabilities
Date: Mon, 12 Oct 2026 20:46:54 +0000
Message-ID: <572974.rc4252182255@nixpkgs.nixlore.dev>
In-Reply-To: <572974.patch.a6143ed02770@nixpkgs.nixlore.dev>
References: <572974@nixpkgs.nixlore.dev> <572974.patch.a6143ed02770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572974#discussion_r4252182255
X-GitHub-Login: kalbasit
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

Please don't remove these tests, they should instead be switched to use garage. If you're unable to work on them then it's fine, I can follow up with a revert and fix myself as I will be releasing ncps 0.10 soon anyways.
