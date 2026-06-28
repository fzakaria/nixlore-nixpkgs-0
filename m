From: "GBHU753" <GBHU753@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modctl: init at 0.2.2
Date: Sun, 28 Jun 2026 06:50:50 +0000
Message-ID: <534946.rc3487481945@nixpkgs.nixlore.dev>
In-Reply-To: <534946.rc3480291288@nixpkgs.nixlore.dev>
References: <534946@nixpkgs.nixlore.dev> <534946.rc3480291288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534946#discussion_r3487481945
X-GitHub-Login: GBHU753
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modctl/package.nix b/pkgs/by-name/mo/modctl/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "-X github.com/modelpack/modctl/pkg/version.GitVersion=v${version}"
> +  ];
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    $out/bin/modctl --help > /dev/null
> +    $out/bin/modctl version 2>&1 | grep -q "v${version}"

Hi @Br1ght0ne,

I've made the suggested fix and raised an issue in the upstream project: https://github.com/modelpack/modctl/issues/580. Please let me know if there is anything else :).
