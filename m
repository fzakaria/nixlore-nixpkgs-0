From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unstructured-client: 0.46.4 -> 0.47.0
Date: Tue, 17 Nov 2026 14:53:50 +0000
Message-ID: <589517.rc4601293781@nixpkgs.nixlore.dev>
In-Reply-To: <589517.rc4601258458@nixpkgs.nixlore.dev>
References: <589517@nixpkgs.nixlore.dev> <589517.rc4601258458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589517#discussion_r4601293781
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unstructured-client/default.nix b/pkgs/development/python-modules/unstructured-client/default.nix
> @@ -61,8 +64,20 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    "test_declared_retry_verdict"
> +  ];
> +
> +  __darwinAllowLocalNetworking = true;
> +
>    meta = {
> -    changelog = "https://github.com/Unstructured-IO/unstructured-python-client/blob/${finalAttrs.src.tag}/RELEASES.md";
> +    changelog = "https://github.com/Unstructured-IO/unstructured-python-client/blob/${finalAttrs.src.rev}/RELEASES.md";

Hi,
I think `rev` is actually the recommended pattern here. It resolves to `tag` when this one is set, but is more robust to overrides.
Like if someone overrides `src` with `rev` (and not `tag`), this won't break.
