From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monkeysAudio: 11.86 -> 11.87
Date: Sun, 23 Nov 2025 16:01:42 +0000
Message-ID: <464274.rc2554173391@nixpkgs.nixlore.dev>
In-Reply-To: <464274.rc2554139699@nixpkgs.nixlore.dev>
References: <464274@nixpkgs.nixlore.dev> <464274.rc2554139699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464274#discussion_r2554173391
X-GitHub-Login: antonmosich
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

Noted for the follow-up PR, thanks!
