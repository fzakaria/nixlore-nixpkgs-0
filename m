From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microhs: init at 0.14.21.0
Date: Wed, 05 Nov 2025 10:03:48 +0000
Message-ID: <458599.rc2493791784@nixpkgs.nixlore.dev>
In-Reply-To: <458599.patch.5d3f02782f21@nixpkgs.nixlore.dev>
References: <458599@nixpkgs.nixlore.dev> <458599.patch.5d3f02782f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458599#discussion_r2493791784
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microhs/package.nix b/pkgs/by-name/mi/microhs/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "MicroHs";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Tq8fjI3LCP4NWrmbMP0xyhY2fjRmsMCEvgfDQ/SB5Bo=";
> +  };
> +
> +  # mcabal doesn't seem to respect the make flag and fails with /homeless-shelter
> +  # This works around the issue
> +  HOME = "/tmp/fakehome";

```suggestion
  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
```
