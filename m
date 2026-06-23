From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "pkgs-lib/formats: Use .attrs.json where possible"
Date: Tue, 23 Jun 2026 17:21:40 +0000
Message-ID: <534609.rc3461631041@nixpkgs.nixlore.dev>
In-Reply-To: <534609.patch.7601f8a10854@nixpkgs.nixlore.dev>
References: <534609@nixpkgs.nixlore.dev> <534609.patch.7601f8a10854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534609#discussion_r3461631041
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
> @@ -210,6 +227,16 @@ runBuildTests {
> [...]
> +  yaml_1_2Null = shouldPass {
> +    format = formats.yaml_1_2 { };
> +    input = null;
> +    # nixfmt insists on removing indentation, so force it with ${"  "}
> +    expected = ''
> +
> +      ${"  "}null
> +    '';

How about using `"` instead of `''` if we have to fight indented-string semantics?
```suggestion
    expected = "\n  null\n";
```
