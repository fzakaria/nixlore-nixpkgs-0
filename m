From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: allow easy overriding
Date: Wed, 29 Jul 2026 18:50:39 +0000
Message-ID: <543717.rc3677203902@nixpkgs.nixlore.dev>
In-Reply-To: <543717.patch.fc2aa85dc6be@nixpkgs.nixlore.dev>
References: <543717@nixpkgs.nixlore.dev> <543717.patch.fc2aa85dc6be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543717#discussion_r3677203902
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clementine/package.nix b/pkgs/by-name/cl/clementine/package.nix
> @@ -32,14 +32,13 @@
>    libsepol,
>    orc,
>    alsa-lib,
> +  withIpod ? false,

perhaps
```suggestion
  withIpod ? config.clementine.ipod or false,
```
and so on for backward compat?
There are downstream users:
https://github.com/search?type=code&q=-repo%3Anixos%2Fnixpkgs+lang%3Anix+-is%3Afork+config.clementine
