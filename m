From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Wed, 12 Aug 2026 15:21:52 +0000
Message-ID: <550046.rc3767773374@nixpkgs.nixlore.dev>
In-Reply-To: <550046.rc3766230553@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.rc3766230553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3767773374
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    tag = "release-${finalAttrs.version}";
> +    hash = "sha256-GOgOEP6dx1E/rIe4HBR35TM294ad8ywcBXVea1xFOag=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace config/environments/production.rb \
> +      --replace-fail "config.force_ssl = true" "config.force_ssl = false"
> +    rm -f yarn.lock

should be fine bc i imagine most people deploying this would put it behind reverse proxy
