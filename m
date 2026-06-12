From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-proxy: init at 1.0.0
Date: Fri, 12 Jun 2026 21:53:00 +0000
Message-ID: <530918.rc3406419883@nixpkgs.nixlore.dev>
In-Reply-To: <530918.patch.dfb51b5a0f23@nixpkgs.nixlore.dev>
References: <530918@nixpkgs.nixlore.dev> <530918.patch.dfb51b5a0f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530918#discussion_r3406419883
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-proxy/package.nix b/pkgs/by-name/st/stalwart-proxy/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      lib.licenses.agpl3Only
> +      {
> +        fullName = "Stalwart Enterprise License 2.0 (SELv2) Agreement";
> +        url = "https://github.com/stalwartlabs/proxy/blob/main/LICENSES/LicenseRef-SEL.txt";
> +        free = false;
> +        redistributable = false;
> +      }
> +    ];

```suggestion
    license = lib.licenses.OR [
      lib.licenses.agpl3Only
      {
        fullName = "Stalwart Enterprise License 2.0 (SELv2) Agreement";
        url = "https://github.com/stalwartlabs/proxy/blob/main/LICENSES/LicenseRef-SEL.txt";
        free = false;
        redistributable = false;
      }
    ];
```

I have checked that all the files in the repo contain `SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-SEL`, there does not seem to be code that is exclusively SELv1/2 licensed
