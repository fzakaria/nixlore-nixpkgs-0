From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.grip: use pytestCheckHook
Date: Tue, 21 Jul 2026 18:24:54 +0000
Message-ID: <543960.rc3624688257@nixpkgs.nixlore.dev>
In-Reply-To: <543960.patch.179acaea8e42@nixpkgs.nixlore.dev>
References: <543960@nixpkgs.nixlore.dev> <543960.patch.179acaea8e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543960#discussion_r3624688257
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grip/default.nix b/pkgs/development/python-modules/grip/default.nix
> @@ -56,13 +51,19 @@ buildPythonPackage (finalAttrs: {
> [...]
> +  nativeCheckInputs = [
> +    responses
> +    pytestCheckHook
> +  ];
> +
> +  enabledTestMarks = [ "not assumption" ];
> +
> +  preCheck = ''

Use `addBinToPathHook`
