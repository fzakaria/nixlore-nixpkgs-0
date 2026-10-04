From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xpraWithNvenc: fix build, remove cudatoolkit; add nv-codec-headers-13
Date: Sun, 04 Oct 2026 08:43:10 +0000
Message-ID: <567893.rc4176801575@nixpkgs.nixlore.dev>
In-Reply-To: <567893.patch.f826e9e64469@nixpkgs.nixlore.dev>
References: <567893@nixpkgs.nixlore.dev> <567893.patch.f826e9e64469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567893#discussion_r4176801575
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
> @@ -296,12 +297,12 @@ effectiveBuildPythonApplication rec {
>    meta = {
>      homepage = "https://github.com/Xpra-org/xpra";
>      description = "Persistent remote applications for X";
> -    changelog = "https://github.com/Xpra-org/xpra/releases/tag/v${version}";
> +    changelog = "https://github.com/Xpra-org/xpra/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/Xpra-org/xpra/releases/tag/${finalAttrs.src.tag}";
```
