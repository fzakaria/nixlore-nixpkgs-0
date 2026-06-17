From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add flint lang packages
Date: Wed, 17 Jun 2026 16:54:50 +0000
Message-ID: <530494.rc3430002048@nixpkgs.nixlore.dev>
In-Reply-To: <530494.patch.70918cd6a9f4@nixpkgs.nixlore.dev>
References: <530494@nixpkgs.nixlore.dev> <530494.patch.70918cd6a9f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530494#discussion_r3430002048
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flintc/package.nix b/pkgs/by-name/fl/flintc/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "flint-lang";
> +    repo = "flintc";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "75fcedf31ccacd26733ed5a5ae19b6ab410ce3aa256bcf79ed8678d8362897a4";
> +  };
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];

```suggestion
  nativeBuildInputs = [
    autoPatchelfHook
    lld
    zig
  ];
```
Adding Zig to `nativeBuildInputs` automatically triggers a few nice overrides for the build process (as described [here](https://nixos.org/manual/nixpkgs/stable/#zig)).
