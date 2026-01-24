From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whosthere: init at 0.2.1
Date: Sat, 24 Jan 2026 11:23:22 +0000
Message-ID: <483331.rc2724056050@nixpkgs.nixlore.dev>
In-Reply-To: <483331.patch.1d22eb4b227c@nixpkgs.nixlore.dev>
References: <483331@nixpkgs.nixlore.dev> <483331.patch.1d22eb4b227c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483331#discussion_r2724056050
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whosthere/package.nix b/pkgs/by-name/wh/whosthere/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-jwXJ+mF3r+Xg3lyQzwzfGp3TmfVjnxO9Lg272zeTREY=";
> +  };
> +
> +  vendorHash = "sha256-ZiomQ+Md0kFkq7nERsnLZwkA9nlcvglMtzJV7NX3Igs=";
> +
> +  # fails, because tests needs filesystem access
> +  doCheck = false;

Do *all* tests need filesystem access? If not, it makes more sense to [only skip the failing ones](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/go.section.md#skipping-tests-ssec-skip-go-tests).
