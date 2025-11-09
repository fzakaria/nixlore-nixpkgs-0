From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zensical: init at 0.0.15
Date: Sun, 09 Nov 2025 18:54:03 +0000
Message-ID: <460052.rc2508257041@nixpkgs.nixlore.dev>
In-Reply-To: <460052.patch.c254e73904c0@nixpkgs.nixlore.dev>
References: <460052@nixpkgs.nixlore.dev> <460052.patch.c254e73904c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460052#discussion_r2508257041
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zensical/package.nix b/pkgs/by-name/ze/zensical/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  nativeCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +
> +  meta = {
> +    description = "Static site generator for documentation, by the creators of Material for MkDocs";
> +    homepage = "https://zensical.org/docs";
> +    changelog = "https://github.com/zensical/zensical/releases/tag/${src.tag}";

```suggestion
    changelog = "https://github.com/zensical/zensical/releases/tag/${version}";
```
because `fetchPypi` has no `tag` field
