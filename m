From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sat, 13 Jun 2026 20:45:30 +0000
Message-ID: <523179.rc3408585101@nixpkgs.nixlore.dev>
In-Reply-To: <523179.r4432123946@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.r4432123946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3408585101
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiovban/default.nix b/pkgs/development/python-modules/aiovban/default.nix
> @@ -1,32 +1,51 @@
> [...]
> +
> +  dependencies = [ textual ];
> +
> +  # avoid infinite recursion with aiovban-pyaudio
> +  doCheck = false;
> +
> +  nativeCheckInputs = [
> +    aiovban-pyaudio

missing the cli extra

https://github.com/wmbest2/aiovban/blob/6a67d3cd26035465792b32a59499476db9b258aa/pyproject.toml#L46
