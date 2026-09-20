From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] chipass: init at 2026.09.0
Date: Sun, 20 Sep 2026 10:16:53 +0000
Message-ID: <565190.rc4056708381@nixpkgs.nixlore.dev>
In-Reply-To: <565190.patch.33836810328d@nixpkgs.nixlore.dev>
References: <565190@nixpkgs.nixlore.dev> <565190.patch.33836810328d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565190#discussion_r4056708381
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chipass/package.nix b/pkgs/by-name/ch/chipass/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +  };
> +
> +  # Upstream develops against a build of PCSC from Xcode.
> +  # The types are incompatible with nixpkgs pcsclite.
> +  # https://github.com/NixOS/nixpkgs/issues/520227
> +  postPatch = ''
> +    substituteInPlace src/keys/drivers/YubiKeyInterfacePCSC.cpp \
> +      --replace-fail "typedef uint32_t RETVAL;" "typedef int32_t RETVAL;"

We should probably fix this upstream...
