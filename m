From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Tue, 23 Jun 2026 15:36:15 +0000
Message-ID: <531798.rc3460976536@nixpkgs.nixlore.dev>
In-Reply-To: <531798.patch.435c65e2b043@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev> <531798.patch.435c65e2b043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#discussion_r3460976536
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-langservers-extracted/package.nix b/pkgs/by-name/vs/vscode-langservers-extracted/package.nix
> @@ -1,56 +1,85 @@
> [...]
> +    else
> +      "resources/app/extensions";
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ]
> +  # The Darwin release is a zip.
> +  # stdenv unpacks the Linux tarball (tar.gz) natively.

Interesting to know that stdenv extracts from tar archives. I'd always assumed we _needed_ fetchTarball for that!

We should note that vscodium.src ought to use fetchTarball & fetchZip as appropriate

https://github.com/NixOS/nixpkgs/blob/567a49d1913ce81ac6e9582e3553dd90a955875f/pkgs/applications/editors/vscode/vscodium.nix#L54-L57



```suggestion
  # stdenv unpacks the Linux tarball (tar.gz) natively.
  # FIXME: update vscodium.src to use fetchTarball & fetchZip
```
