From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Wed, 18 Mar 2026 15:14:49 +0000
Message-ID: <500971.rc2954197339@nixpkgs.nixlore.dev>
In-Reply-To: <500971@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2954197339
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/test_nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/test_nix_required_mounts.py
> @@ -0,0 +1,134 @@
> [...]
> +
> +        # 3. Globbing setup
> +        self.glob_base = "testfolder/globbing"
> +        self.glob_a = self.create_path(f"{self.glob_base}/a")
> +        self.glob_c = self.create_path(f"{self.glob_base}/c")
> +
> +    def tearDown(self):
> +        shutil.rmtree(self.test_dir)

`with TemporaryDirectory() as test_dir:` https://github.com/NixOS/nixpkgs/pull/500772/changes#diff-35d8b1262a71dac56c8aefaabee843c5f6b229f200ddc90385d68111e51ac714R56-R62
