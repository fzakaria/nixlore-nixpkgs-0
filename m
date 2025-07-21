From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustdress: init at 0.5.2
Date: Mon, 21 Jul 2025 03:06:40 +0000
Message-ID: <426511.rc2218104678@nixpkgs.nixlore.dev>
In-Reply-To: <426511.patch.191d8dfc8cc2@nixpkgs.nixlore.dev>
References: <426511@nixpkgs.nixlore.dev> <426511.patch.191d8dfc8cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426511#discussion_r2218104678
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdress/package.nix b/pkgs/by-name/ru/rustdress/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Self-hosted Lightning Address Server";
> +    homepage = "https://github.com/${owner}/${pname}";
> +    license = licenses.mit;
> +    platforms = platforms.unix;
> +  };
> +}

- Use `nix fmt`
- `tag` and `hash` are preferred over `rev` and `sha256`
- Use strings instead of vars for some options
- `meta = with lib;` is not encourage, evaluation takes longer.
- add yourself as a maintainer - [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md)
- include `meta.mainProgram`

```suggestion
{
  lib,
  fetchFromGitHub,
  rustPlatform,
  cmake,
  openssl,
  pkg-config,
}:

rustPlatform.buildRustPackage rec {
  pname = "rustdress";
  version = "0.5.2";

  src = fetchFromGitHub {
    owner = "niteshbalusu11";
    repo = "rustdress";
    tag = "v${version}";
    hash = "sha256-XEXvAAnktr7gfk3y8kLtrVmg0slx5wc4dCCWT2r+Wj0=";
  };

  cargoHash = "sha256-COuHTjEy/VkfVd2/kjTKw1kiJI0XC72TEXaS8lVXsAQ=";

  nativeBuildInputs = [
    cmake
    pkg-config
  ];
  buildInputs = [
    openssl
  ];

  meta = {
    description = "Self-hosted Lightning Address Server";
    homepage = "https://github.com/niteshbalusu11/rustdress";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers [ ]; # add yourself
    mainProgram = "rustdress";
  };
}
```
