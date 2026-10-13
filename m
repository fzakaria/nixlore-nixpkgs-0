From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.json-repair: 0.55.2 -> 0.63.5
Date: Tue, 13 Oct 2026 21:34:20 +0000
Message-ID: <567678.rc4264270602@nixpkgs.nixlore.dev>
In-Reply-To: <567678.patch.a607200fc1b4@nixpkgs.nixlore.dev>
References: <567678@nixpkgs.nixlore.dev> <567678.patch.a607200fc1b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567678#discussion_r4264270602
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-repair/default.nix b/pkgs/development/python-modules/json-repair/default.nix
> @@ -2,25 +2,31 @@
> [...]
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    jsonschema
> +  ];
> +
> +  optionalDependencies = [ jsonschema ];

```suggestion
  optional-dependencies.schema = [ jsonschema pydantic ];
```
