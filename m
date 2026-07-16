From: "remix7531" <remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocq-mcp: init at 0.3.1-unstable-2026-07-21; python3Packages.pytanque: init at 0.2.2
Date: Thu, 16 Jul 2026 20:34:33 +0000
Message-ID: <542647.rc3598737018@nixpkgs.nixlore.dev>
In-Reply-To: <542647.rc3598296897@nixpkgs.nixlore.dev>
References: <542647@nixpkgs.nixlore.dev> <542647.rc3598296897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542647#discussion_r3598737018
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytanque/default.nix b/pkgs/development/python-modules/pytanque/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    requests
> +    typing-extensions
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  # Tests require a running pet-server (Petanque/coq-lsp).
> +  doCheck = false;

pet-server is not packaged (optional coq-lsp target needing lwt), so the socket tests self-skip. I enabled the few stdio tests, which use real pet via coqPackages.coq-lsp.
