From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u2c: init at 2.25
Date: Sun, 29 Nov 2026 19:48:23 +0000
Message-ID: <595085.rc4732889944@nixpkgs.nixlore.dev>
In-Reply-To: <595085.patch.ec2c4f43ca6e@nixpkgs.nixlore.dev>
References: <595085@nixpkgs.nixlore.dev> <595085.patch.ec2c4f43ca6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595085#discussion_r4732889944
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u2/u2c/package.nix b/pkgs/by-name/u2/u2c/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Upload to copyparty";
> +    homepage = "https://github.com/9001/copyparty";
> +    mainProgram = "u2c";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.teesh3rt ];
> +  };

```suggestion
    priority = 3;
  };
```

When both `copyparty` and `u2c` packages are installed in the same system, this makes `u2c`'s version of `bin/u2c` take precedence. Docs: https://nixos.org/manual/nixpkgs/stable/#var-meta-priority
