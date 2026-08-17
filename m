From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flame: init at 2.4.0, add NixOS module
Date: Mon, 17 Aug 2026 16:25:39 +0000
Message-ID: <551448.rc3797193191@nixpkgs.nixlore.dev>
In-Reply-To: <551448.patch.0e283f6d067b@nixpkgs.nixlore.dev>
References: <551448@nixpkgs.nixlore.dev> <551448.patch.0e283f6d067b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551448#discussion_r3797193191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/flame.nix b/nixos/tests/flame.nix
> @@ -0,0 +1,23 @@
> [...]
> +      "f /etc/flame-password 0400 root root - testpassword"
> +    ];
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("flame.service")
> +    machine.wait_for_open_port(5005)
> +    machine.succeed("curl -f http://localhost:5005/")

Can we test some basic functionality?
