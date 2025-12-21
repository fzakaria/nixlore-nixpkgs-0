From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agevault: init at 1.1.1
Date: Sun, 21 Dec 2025 08:56:57 +0000
Message-ID: <459756.rc2637689695@nixpkgs.nixlore.dev>
In-Reply-To: <459756.patch.8ef90395ab64@nixpkgs.nixlore.dev>
References: <459756@nixpkgs.nixlore.dev> <459756.patch.8ef90395ab64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459756#discussion_r2637689695
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agevault/package.nix b/pkgs/by-name/ag/agevault/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "agevault";
> +  version = "1.1.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/ndavd/agevault/releases/download/v${version}/agevault_${version}_linux_amd64.tar.gz";
> +    sha256 = "0w2j3dis7q5gp39c58h0sg6kldjsjgcrnmnyk0312apixkrh49a3";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "ndavd";
    repo = "agevault";
    tag = "v${finalAttrs.version}";
    hash = "sha256-f7t/hzBfZi3OJtYPM4n5bDhm+LcceinDUZIpVsSSl/s=";
  };
  
  vendorHash = "sha256-jiSYg4+RLzezW1D1kWxmNoEn0rlbXRzU3BsK16aP0tw=";
```
