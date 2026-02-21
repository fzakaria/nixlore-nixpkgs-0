From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onepassword-sdk: init at 0.4.1b1
Date: Sat, 21 Feb 2026 09:01:04 +0000
Message-ID: <492333.rc2836000325@nixpkgs.nixlore.dev>
In-Reply-To: <492333.patch.2b2f3872caaf@nixpkgs.nixlore.dev>
References: <492333@nixpkgs.nixlore.dev> <492333.patch.2b2f3872caaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492333#discussion_r2836000325
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onepassword-sdk/default.nix b/pkgs/development/python-modules/onepassword-sdk/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "onepassword-sdk";
> +  version = "0.4.1b1";
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-56a2/a498JdgUWYzpdLcgVOXAAWH0boB9e9H/lq1/O4=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "1Password";
    repo = "onepassword-sdk-python";
    tag = "v${version};
    hash = "<REPLACE>";
  };
```
We always prefer using github sources rather than Pypi.
