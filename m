From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccase: init at 0.5.1
Date: Fri, 02 Oct 2026 14:28:12 +0000
Message-ID: <561703.rc4166666546@nixpkgs.nixlore.dev>
In-Reply-To: <561703.patch.a184f20a6979@nixpkgs.nixlore.dev>
References: <561703@nixpkgs.nixlore.dev> <561703.patch.a184f20a6979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561703#discussion_r4166666546
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccase/package.nix b/pkgs/by-name/cc/ccase/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-VkykOOMHUsJhfktNRfHx+kvB2331PPhT5pW5bX+kLng=";
> +  };
> +
> +  __structuredAttrs = true;
> +
> +  cargoHash = "sha256-gi7CR5UUD+qUQ6wx0XepzyHHq9RH7SnsMXIKV4JoiQg=";
> +

```suggestion
	versionCheckHook,
  nix-update-script,
  rustPlatform,
}:
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "ccase";
  version = "0.5.1";

  src = fetchFromGitHub {
    owner = "stringcase";
    repo = "ccase";
    tag = finalAttrs.version;
    hash = "sha256-VkykOOMHUsJhfktNRfHx+kvB2331PPhT5pW5bX+kLng=";
  };

  __structuredAttrs = true;

  cargoHash = "sha256-gi7CR5UUD+qUQ6wx0XepzyHHq9RH7SnsMXIKV4JoiQg=";

  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;
```
