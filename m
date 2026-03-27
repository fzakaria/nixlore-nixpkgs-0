From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metaphlan: init at 4.2.4
Date: Fri, 27 Mar 2026 14:30:33 +0000
Message-ID: <504118.rc3001344772@nixpkgs.nixlore.dev>
In-Reply-To: <504118.patch.491f91291474@nixpkgs.nixlore.dev>
References: <504118@nixpkgs.nixlore.dev> <504118.patch.491f91291474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504118#discussion_r3001344772
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metaphlan/package.nix b/pkgs/by-name/me/metaphlan/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    packaging
> +    pandas
> +    pysam
> +    requests
> +    scipy
> +  ];
> +
> +  nativeBuildInputs = with pkgs; [ phylophlan ];

`nativeBuildInputs` only guarantees availability at build time; it will not reliably make `phylophlan` available when users run `metaphlan`. If MetaPhlAn depends on `phylophlan` at runtime, move it to `propagatedBuildInputs` (or an equivalent runtime inputs field used in this packaging style) so it’s on PATH for consumers.
```suggestion
  propagatedBuildInputs = with pkgs; [ phylophlan ];
```
