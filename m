From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: patch out Werror
Date: Mon, 13 Oct 2025 11:58:42 +0000
Message-ID: <451301.rc2426133893@nixpkgs.nixlore.dev>
In-Reply-To: <451301.patch.63c863b8aa3f@nixpkgs.nixlore.dev>
References: <451301@nixpkgs.nixlore.dev> <451301.patch.63c863b8aa3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451301#discussion_r2426133893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -41,6 +41,9 @@ flutter324.buildFlutterApplication rec {
>    postPatch = ''
>      rmdir assets/simple-icons
>      ln -s ${simple-icons} assets/simple-icons
> +
> +    substituteInPlace linux/CMakeLists.txt \
> +      --replace-warn " -Werror" ""

```suggestion
      --replace-fail " -Werror" ""
```
