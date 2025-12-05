From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vex-tui: init at 2.0.1
Date: Fri, 05 Dec 2025 05:14:16 +0000
Message-ID: <466250.rc2591427230@nixpkgs.nixlore.dev>
In-Reply-To: <466250@nixpkgs.nixlore.dev>
References: <466250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466250#discussion_r2591427230
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vex-tui/package.nix b/pkgs/by-name/ve/vex-tui/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "CodeOne45";
> +    repo = "vex-tui";
> +    rev = "v${version}";
> +    hash = "sha256-rxpC+WyBlDELT8cfnTVkW8V6+z1mIultGhw/DoFOblQ=";
> +  };
> +
> +  vendorHash = "sha256-PvaV0tJjIVppB36Cxg4aAKX0MBjgFC5S4GTs1zHxCCU=";
> +

the author [intends](https://github.com/CodeOne45/vex-tui/blob/f698eb0bc0f4804c0d944a111c4736d79b30347a/Makefile#L11) that the executable is to be named `vex`, let's follow that
```suggestion
  postInstall = ''
    mv $out/bin/{vex-tui,vex}
  '';
```
sadly, `GOFLAGS = ["-o" "vex"];` can't be used, it throws an error
