From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: preserve permissions of unpacked ASAR files
Date: Fri, 23 Oct 2026 13:54:07 +0000
Message-ID: <573515.rc4360282674@nixpkgs.nixlore.dev>
In-Reply-To: <573515.patch.7ac19a64ea46@nixpkgs.nixlore.dev>
References: <573515@nixpkgs.nixlore.dev> <573515.patch.7ac19a64ea46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573515#discussion_r4360282674
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -414,6 +414,11 @@ stdenv.mkDerivation (
>            packed="resources/app/node_modules.asar"
>            unpacked="resources/app/node_modules"
>            asar extract "$packed" "$unpacked"
> +          # ASAR extraction does not preserve executable permissions for unpacked files.


```suggestion
          # FIXME: drop this when `asar extract` preserves the mode of unpacked files in
          # the archives Microsoft ships, fixes https://github.com/NixOS/nixpkgs/issues/573021
```
