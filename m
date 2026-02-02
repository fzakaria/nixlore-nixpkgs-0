From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grasp-backend: init at 1.0.1
Date: Mon, 02 Feb 2026 15:43:59 +0000
Message-ID: <483745.rc2754989975@nixpkgs.nixlore.dev>
In-Reply-To: <483745.patch.a33269e6616d@nixpkgs.nixlore.dev>
References: <483745@nixpkgs.nixlore.dev> <483745.patch.a33269e6616d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483745#discussion_r2754989975
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grasp-backend/package.nix b/pkgs/by-name/gr/grasp-backend/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-4eHY58ulvLGkKHfEishRlWPI52juxWP2zzUDwRmTM/k=";
> +  };
> +
> +  build-system = with python3Packages; [
> +    hatch-vcs
> +    hatchling
> +  ];

Have you tried running the tests?


```suggestion
  ];
  
  nativeCheckInputs = [
    pytestCheckHook
  ];
```
If there are none, explicitly set:
```nix
# No tests
doCheck = false;
```
