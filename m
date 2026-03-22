From: "ThyMYthOS" <ThyMYthOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add XWiki web app
Date: Sun, 22 Mar 2026 19:19:01 +0000
Message-ID: <491912.rc2971954162@nixpkgs.nixlore.dev>
In-Reply-To: <491912.rc2969949029@nixpkgs.nixlore.dev>
References: <491912@nixpkgs.nixlore.dev> <491912.rc2969949029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491912#discussion_r2971954162
X-GitHub-Login: ThyMYthOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xwiki.nix b/nixos/tests/xwiki.nix
> @@ -0,0 +1,51 @@
> [...]
> +    services.tomcat.port = 8080;
> +  };
> +
> +  testScript = ''
> +    start_all()
> +    machine.wait_for_unit("tomcat.service")
> +    machine.wait_for_open_port(8080)
> +    print(machine.succeed("curl -sS --connect-timeout 5 --max-time 180 -D /tmp/xwiki-headers.txt -o /tmp/xwiki-body.html http://localhost:8080/ || true"))

The first request takes quite long as XWiki does some expensive initialisation sequence.
