From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pages.services.default: init
Date: Fri, 04 Sep 2026 02:05:32 +0000
Message-ID: <554366.rc3930269652@nixpkgs.nixlore.dev>
In-Reply-To: <554366.patch.775afc1dbc04@nixpkgs.nixlore.dev>
References: <554366@nixpkgs.nixlore.dev> <554366.patch.775afc1dbc04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554366#discussion_r3930269652
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/git-pages.nix b/nixos/tests/git-pages.nix
> @@ -0,0 +1,65 @@
> [...]
> +      machine.wait_for_open_port(80)
> +      machine.wait_for_unit("git-pages.service")
> +      machine.wait_for_open_port(3001)
> +      machine.wait_for_open_port(3002)
> +      machine.fail("curl -f http://localhost/.git-pages/health")
> +      machine.succeed("curl -f http://localhost/ -X PUT --data-binary @${testSite} --header 'Content-Type: application/x-tar'")
> +      machine.succeed("sleep 1")
> +      machine.succeed("curl -f http://localhost/.git-pages/health")

Can this be `machine.wait_until_succeeds` instead, for a less fragile test?
