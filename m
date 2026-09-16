From: "27Aaron" <27Aaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilihud: init at 0.7.1
Date: Wed, 16 Sep 2026 07:58:36 +0000
Message-ID: <558704.rc4023761558@nixpkgs.nixlore.dev>
In-Reply-To: <558704.rc4022985765@nixpkgs.nixlore.dev>
References: <558704@nixpkgs.nixlore.dev> <558704.rc4022985765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558704#discussion_r4023761558
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilihud/package.nix b/pkgs/by-name/bi/bilihud/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +    inherit hash;
> +    fetchSubmodules = true;
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace bilihud.desktop \
> +      --replace-fail "Categories=Utility;Network;" "Categories=AudioVideo;"
> +  '';

Good question — it turned out not to be needed. I ran `desktop-file-validate` on the upstream `.desktop` file and it only produces a hint ("contains more than one main category"), not an error, so I removed the `postPatch` and the entry is now installed exactly as upstream ships it.
