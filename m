From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextpnr: Update to 0.11.1 and add support for nexus and gatemate
Date: Tue, 01 Sep 2026 23:54:15 +0000
Message-ID: <557828.rc3909500382@nixpkgs.nixlore.dev>
In-Reply-To: <557828.patch.692a2c37467a@nixpkgs.nixlore.dev>
References: <557828@nixpkgs.nixlore.dev> <557828.patch.692a2c37467a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557828#discussion_r3909500382
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prjoxide/package.nix b/pkgs/by-name/pr/prjoxide/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  cargoPatches = [ ./fix-cargo-lock.patch ];
> +
> +  cargoHash = "sha256-+KCoH1ibHAGdD66r/kbLK1HCkKot1VmxNnbcpR8QRbA=";
> +
> +  # The cargo build fails during the check phase due to not
> +  # Being able to find python symbols. This fixes it
> +  RUSTFLAGS = "-l python${python3.pythonVersion}";

```suggestion
  env.RUSTFLAGS = "-l python${python3.pythonVersion}";
```
