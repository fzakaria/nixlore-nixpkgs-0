From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codediff: init at 0.28.1
Date: Fri, 20 Nov 2026 14:09:00 +0000
Message-ID: <590580.rc4643413688@nixpkgs.nixlore.dev>
In-Reply-To: <590580.patch.70fed8e03a22@nixpkgs.nixlore.dev>
References: <590580@nixpkgs.nixlore.dev> <590580.patch.70fed8e03a22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590580#discussion_r4643413688
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codediff/package.nix b/pkgs/by-name/co/codediff/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  checkFlags = [
> +    # The build directory is not a git repository, so this test cannot pass
> +    # in the Nix sandbox.
> +    "--skip=it_works_on_this_repository"
> +    # These tests spawn the binary on a real PTY, which is not available
> +    # in the Nix build sandbox.
> +    "--skip=terminal::"
> +  ];

```suggestion
  ];
  
  __darwinAllowLocalNetworking = true;
```
Let's try that...
