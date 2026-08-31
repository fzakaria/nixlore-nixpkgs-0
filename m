From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodebb: init at 4.15.1
Date: Mon, 31 Aug 2026 11:57:28 +0000
Message-ID: <556079.rc3894204328@nixpkgs.nixlore.dev>
In-Reply-To: <556079.patch.90784f7ab8c3@nixpkgs.nixlore.dev>
References: <556079@nixpkgs.nixlore.dev> <556079.patch.90784f7ab8c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556079#discussion_r3894204328
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nodebb/basic.nix b/nixos/tests/nodebb/basic.nix
> @@ -0,0 +1,70 @@
> [...]
> +      port = toString nodes.machine.services.nodebb.settings.port;
> +      url = nodes.machine.services.nodebb.settings.url;
> +    in
> +    ''
> +      start_all()
> +      machine.wait_for_unit("nodebb.service")
> +      machine.wait_for_open_port(${port})
> +

you may need to add additional test cases to catch the error logs above
