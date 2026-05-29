From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-7.0: init at 7.0.6, opensearch-2: reinit at 2.19.5
Date: Fri, 29 May 2026 22:07:04 +0000
Message-ID: <508573.rc3327135020@nixpkgs.nixlore.dev>
In-Reply-To: <508573.patch.4432ff3c2ff5@nixpkgs.nixlore.dev>
References: <508573@nixpkgs.nixlore.dev> <508573.patch.4432ff3c2ff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508573#discussion_r3327135020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensearch-2/package.nix b/pkgs/by-name/op/opensearch-2/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out
> +    cp -R bin config lib modules plugins $out
> +
> +    substituteInPlace $out/bin/opensearch \
> +      --replace 'bin/opensearch-keystore' "$out/bin/opensearch-keystore"

```suggestion
      --replace-fail 'bin/opensearch-keystore' "$out/bin/opensearch-keystore"
```
