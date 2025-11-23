From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monkeysAudio: 11.86 -> 11.87
Date: Sun, 23 Nov 2025 15:09:14 +0000
Message-ID: <464274.rc2554139699@nixpkgs.nixlore.dev>
In-Reply-To: <464274.patch.a22cb31c9f40@nixpkgs.nixlore.dev>
References: <464274@nixpkgs.nixlore.dev> <464274.patch.a22cb31c9f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464274#discussion_r2554139699
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monkeysAudio/package.nix b/pkgs/by-name/mo/monkeysAudio/package.nix
> @@ -6,12 +6,19 @@
> [...]
> -    hash = "sha256-YFw8TC38Nmdy37Bzo6p43+Ykt9fmvtAcJmZubsFqJHE=";
> +    urls =
> +      let
> +        fileName = "MAC_${lib.concatStringsSep "" (lib.splitString "." finalAttrs.version)}_SDK.zip";
> +      in
> +      [
> +        "https://monkeysaudio.com/files/${fileName}"
> +        "https://web.archive.org/web/20251123133504/https://monkeysaudio.com/files/${fileName}"

According to [this comment](https://webapps.stackexchange.com/questions/170926/direct-link-to-web-archives-first-copy-of-a-url#comment169608_170931), putting a `0` as the date should lead to the first snapshot of the file, which should hopefully be identical to any other snapshot.
