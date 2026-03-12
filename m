From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ibind: init at 0.1.22
Date: Thu, 12 Mar 2026 23:56:41 +0000
Message-ID: <492576.rc2928122896@nixpkgs.nixlore.dev>
In-Reply-To: <492576.patch.017e3f6b38ca@nixpkgs.nixlore.dev>
References: <492576@nixpkgs.nixlore.dev> <492576.patch.017e3f6b38ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492576#discussion_r2928122896
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibind/default.nix b/pkgs/development/python-modules/ibind/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ];
> +
> +  preCheck = ''
> +    # The file format is just wrong(?)
> +    # NOTE: already fixed upstream, remove when not needed anymore
> +    substituteInPlace "pytest.ini" \
> +      --replace-fail '[tool:pytest]' '[pytest]'
> +  '';

```suggestion
  # The file format is just wrong(?)
  # NOTE: already fixed upstream, remove when not needed anymore
  postPatch = ''
    substituteInPlace "pytest.ini" \
      --replace-fail '[tool:pytest]' '[pytest]'
  '';
```
This needs to be `postPatch`, and go right after `src`
