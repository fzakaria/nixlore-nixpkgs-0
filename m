From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginxModules.otel: init at 0.1.2
Date: Wed, 09 Sep 2026 11:55:33 +0000
Message-ID: <561242.rc3968040323@nixpkgs.nixlore.dev>
In-Reply-To: <561242.patch.c3d9063e0805@nixpkgs.nixlore.dev>
References: <561242@nixpkgs.nixlore.dev> <561242.patch.c3d9063e0805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561242#discussion_r3968040323
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-otel.nix b/nixos/tests/nginx-otel.nix
> @@ -0,0 +1,56 @@
> [...]
> +      machine.wait_for_unit("nginx")
> +      machine.wait_for_open_port(80)
> +
> +      machine.succeed("test -e ${cfg.package}/modules/ngx_otel_module.so")
> +      machine.succeed("grep -F ngx_otel_module.so ${cfg.package}/etc/nginx/dynamic-modules.conf")
> +
> +      response = machine.wait_until_succeeds("curl -fsS http://127.0.0.1/")
> +      assert "otel-ok" in response, response

(nit, consider this an FYI, not a request to change this in here)

There's also `t.assertIn("otel-ok",response)` et al. to use which gives you somewhat useful errors for free.
