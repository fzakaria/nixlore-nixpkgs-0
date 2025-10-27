From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] far2l: fix build issue related to cmake 4
Date: Mon, 27 Oct 2025 00:05:27 +0000
Message-ID: <453567.rc2464181163@nixpkgs.nixlore.dev>
In-Reply-To: <453567.rc2464179787@nixpkgs.nixlore.dev>
References: <453567@nixpkgs.nixlore.dev> <453567.rc2464179787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453567#discussion_r2464181163
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -107,7 +105,8 @@ stdenv.mkDerivation rec {
>    ++ lib.optionals withPython [
>      (lib.cmakeFeature "VIRTUAL_PYTHON" "python")
>      (lib.cmakeFeature "VIRTUAL_PYTHON_VERSION" "python")
> -  ];
> +  ]
> +  ++ [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];

You can add `fetchpatch,` under `fetchFromGitHub,` and this to apply the upstream patch:
```
  patches = [
    (fetchpatch {
      name = "cmake4-fix";
      url = "https://github.com/elfmz/far2l/commit/97ac0a3a0f29110a330d8f8634775e024561e817.patch?full_index=1";
      hash = "sha256-LlCKgFPxoRrb2nD+PARsJCpUXqMO0rLyNbuvLh949fU=";
    })
  ];
```
