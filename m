From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-memory-saver: init at 0.0.9.post1
Date: Tue, 02 Jun 2026 13:32:54 +0000
Message-ID: <527095.rc3341559608@nixpkgs.nixlore.dev>
In-Reply-To: <527095.rc3341390793@nixpkgs.nixlore.dev>
References: <527095@nixpkgs.nixlore.dev> <527095.rc3341390793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527095#discussion_r3341559608
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch-memory-saver/default.nix b/pkgs/development/python-modules/torch-memory-saver/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    torch
> +  ];
> +
> +  pythonImportsCheck = [ "torch_memory_saver" ];
> +
> +  preCheck = ''
> +    ln -s build/*/*.so .
> +  '';

It does install these to $out, but the checks run in $sourceRoot.
