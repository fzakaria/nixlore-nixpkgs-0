From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliyunpan: init at 0.3.7
Date: Wed, 28 Jan 2026 04:05:12 +0000
Message-ID: <483949.rc2734763178@nixpkgs.nixlore.dev>
In-Reply-To: <483949.patch.74cc2f96699f@nixpkgs.nixlore.dev>
References: <483949@nixpkgs.nixlore.dev> <483949.patch.74cc2f96699f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483949#discussion_r2734763178
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/aliyunpan/package.nix b/pkgs/by-name/al/aliyunpan/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +    ldflags = [
> +      "-s"
> +      "-w"
> +    ];
> +
> +    # skip test
> +    doCheck = false;

We should try to enable tests when possible.  If there are tests that do not work in the nix build sandbox, we can disable only those tests with other tests enabled.  See https://nixos.org/manual/nixpkgs/unstable/#ssec-skip-go-tests  

Each disabled test should have a comment specifying why it is disabled.
