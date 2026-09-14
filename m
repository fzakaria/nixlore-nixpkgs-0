From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activemq-cpp: init at 3.9.5
Date: Mon, 14 Sep 2026 10:04:56 +0000
Message-ID: <561940.rc4004097695@nixpkgs.nixlore.dev>
In-Reply-To: <561940.patch.e06fdc5854c3@nixpkgs.nixlore.dev>
References: <561940@nixpkgs.nixlore.dev> <561940.patch.e06fdc5854c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561940#discussion_r4004097695
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/activemq-cpp/package.nix b/pkgs/by-name/ac/activemq-cpp/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    libtool
> +    pkg-config
> +  ];
> +
> +  postInstall = ''
> +    ln -s $out/include/activemq-cpp-${finalAttrs.version}/* $out/include/
> +  '';
> +

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;
```

We could also add a `versionCheckHook` here to verify that the version reported by `activemqcpp-config` matches the package version. What do you think?
