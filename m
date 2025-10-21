From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.ovito: init at 3.14.1
Date: Tue, 21 Oct 2025 08:38:10 +0000
Message-ID: <452864.rc2447264268@nixpkgs.nixlore.dev>
In-Reply-To: <452864.patch.e738a72f42e8@nixpkgs.nixlore.dev>
References: <452864@nixpkgs.nixlore.dev> <452864.patch.e738a72f42e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452864#discussion_r2447264268
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ovito/default.nix b/pkgs/development/python-modules/ovito/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "ovito";
> +  version = "3.14.0";
> +  pyproject = true;
> +
> +  src = fetchurl {
> +    url = "https://files.pythonhosted.org/packages/b0/73/87b8f942f02a72d5f39ce1eb842c4290a7ef3e841f48a835f29dbc48b670/ovito-3.14.0-cp312-cp312-manylinux_2_28_x86_64.whl";
> +    hash = "sha256-bEr5wAGCzGV7Ll3k71NSwlDvqk9rl3g2eM+qmYBMlwU=";
> +  };

since there's multiple wheels for different Python versions, let's abstract this bit like this: https://github.com/NixOS/nixpkgs/blob/3c3988cce18bf31db263dd0374e34cb65e696def/pkgs/development/python-modules/ray/default.nix#L75-L113 (feel free to ignore Windows wheels, Nix doesn't support non-Unix platforms yet anyway)
