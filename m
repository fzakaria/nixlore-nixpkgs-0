From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtcreator: added function to compose package with plugins
Date: Sun, 19 Oct 2025 12:47:25 +0000
Message-ID: <438322.rc2443296352@nixpkgs.nixlore.dev>
In-Reply-To: <438322@nixpkgs.nixlore.dev>
References: <438322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438322#discussion_r2443296352
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qodeassist-plugin.nix b/nixos/tests/qodeassist-plugin.nix
> @@ -0,0 +1,24 @@
> [...]
> +      ];
> +    };
> +
> +  testScript = ''
> +    # Package is installed as a system package
> +    machine.succeed("which qtcreator")
> +    # QodeAssist plug-in has been loaded
> +    machine.succeed("qtcreator --version | grep 'qodeassist ${pkgs.qt6Packages.qodeassist-plugin.version}'")

This really doesn't need a nixos test, it can just go into the plugin's `passthru.tests` as a `runCommand`.
