From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fasmarm: init at 1.44
Date: Fri, 21 Aug 2026 04:48:54 +0000
Message-ID: <553383.rc3827338651@nixpkgs.nixlore.dev>
In-Reply-To: <553383.patch.50eba766e6e4@nixpkgs.nixlore.dev>
References: <553383@nixpkgs.nixlore.dev> <553383.patch.50eba766e6e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553383#discussion_r3827338651
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fasmarm/package.nix b/pkgs/by-name/fa/fasmarm/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  version = "1.44";
> +
> +  src = fetchzip {
> +    url = "https://arm.flatassembler.net/FASMARM_small.ZIP";
> +    hash = "sha256-gy5Ypx+awJ1+TbMVEyN91Kam6H2tZ4NGVEAHmyz2V8E=";
> +    stripRoot = false;
> +    extension = "zip";
> +  };

```suggestion
let
  fasmarmSrc = fetchzip {
    url = "https://arm.flatassembler.net/FASMARM_small.ZIP";
    hash = "sha256-gy5Ypx+awJ1+TbMVEyN91Kam6H2tZ4NGVEAHmyz2V8E=";
    stripRoot = false;
    extension = "zip";
  };
in
stdenv.mkDerivation {
  pname = "fasmarm";
  version = "1.44";

  # FASMARM is a source overlay, not a loadable add-on, so it must be built as
  # a separate FASM-based executable.
  src = fasm.src;

  postUnpack = ''
    cp -r ${fasmarmSrc}/. "$sourceRoot"
  '';
```
