From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-menu: migrate to by-name
Date: Mon, 10 Nov 2025 15:19:57 +0000
Message-ID: <460376.rc2510979976@nixpkgs.nixlore.dev>
In-Reply-To: <460376.patch.0ed1e1f39214@nixpkgs.nixlore.dev>
References: <460376@nixpkgs.nixlore.dev> <460376.patch.0ed1e1f39214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460376#discussion_r2510979976
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-menu/package.nix b/pkgs/by-name/bi/bitwarden-menu/package.nix
> @@ -1,33 +1,36 @@
> [...]
> +    with python3Packages;
> +    [
> +      pynput
> +      xdg-base-dirs
> +    ]
> +    ++ [
> +      dmenu
> +    ];

The list concatenation pattern splits Python dependencies and system dependencies unnecessarily. Consider using a clearer structure by keeping all dependencies in a single list, as `dmenu` is a system package and mixing it with Python packages may cause confusion. The more conventional approach would be to use `buildInputs` for system dependencies or add a comment explaining why they're combined.
```suggestion
  buildInputs = [
    dmenu
  ];

  dependencies = with python3Packages; [
    pynput
    xdg-base-dirs
  ];
```
