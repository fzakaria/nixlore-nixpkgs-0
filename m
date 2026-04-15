From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livegrep: init at 0-unstable-2026-01-06
Date: Wed, 15 Apr 2026 21:40:36 +0000
Message-ID: <510423.rc3089531392@nixpkgs.nixlore.dev>
In-Reply-To: <510423.patch.128e9f5c9e17@nixpkgs.nixlore.dev>
References: <510423@nixpkgs.nixlore.dev> <510423.patch.128e9f5c9e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510423#discussion_r3089531392
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livegrep/package.nix b/pkgs/by-name/li/livegrep/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +      for go_tool in ${builtins.toString go_tools}; do
> +        install -D -t "$out/bin" "bazel-bin/cmd/$go_tool/''${go_tool}_/$go_tool"
> +      done
> +
> +      mkdir -p "$out/bin/livegrep.runfiles/com_github_livegrep_livegrep"
> +      cp -Lr "bazel-bin/cmd/livegrep/livegrep_/livegrep.runfiles/_main/web" "$out/bin/livegrep.runfiles/com_github_livegrep_livegrep"
> +    '';
> +  };

```suggestion
  };
  
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  doInstallCheck = true;
```
If applicable.
