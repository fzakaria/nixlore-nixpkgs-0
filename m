From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimidicast: init at 1.4
Date: Sun, 10 Aug 2025 16:17:17 +0000
Message-ID: <432556.rc2265348401@nixpkgs.nixlore.dev>
In-Reply-To: <432556.patch.f440d9988c05@nixpkgs.nixlore.dev>
References: <432556@nixpkgs.nixlore.dev> <432556.patch.f440d9988c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432556#discussion_r2265348401
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multimidicast/package.nix b/pkgs/by-name/mu/multimidicast/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "1.4";
> +
> +  src = fetchurl {
> +    url = "https://llg.cubic.org/tools/multimidicast/multimidicast-${version}.tar.gz";
> +    hash = "sha256-NmDPQS+Rib1ro20PrhDYHX7kAvhmENlPKSptljA8vh4=";
> +  };
> +
> +  nativeBuildInputs = [ alsa-lib ];

```suggestion
  buildInputs = [ alsa-lib ];
```
libraries go to `buildInputs`, executables (used at build time) go to `nativeBuildInputs`
