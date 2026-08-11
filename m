From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qaul, qauld: init at 2.0.0-rc.6
Date: Tue, 11 Aug 2026 14:25:36 +0000
Message-ID: <549249.rc3758820485@nixpkgs.nixlore.dev>
In-Reply-To: <549249.rc3756614758@nixpkgs.nixlore.dev>
References: <549249@nixpkgs.nixlore.dev> <549249.rc3756614758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549249#discussion_r3758820485
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/qauld.nix b/nixos/modules/services/networking/qauld.nix
> @@ -0,0 +1,119 @@
> [...]
> +            cfg.name
> +          ]
> +        );
> +        WorkingDirectory = cfg.dataDir;
> +        StateDirectory = lib.mkIf (cfg.dataDir == "/var/lib/qauld") "qauld";
> +        DynamicUser = true;
> +
> +        AmbientCapabilities = "";

I think the NixOS tests should answer this kind of question

If something breaks, it's kind of the same approach of cockpit, we update the tests to catch that and then fix the issue that makes the tests break

In cockpit at least I never test locally, if nixpkgs-review -p nixosTests.cockpit says it's ok then it's ok
