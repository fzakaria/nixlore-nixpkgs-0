From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stamp: init at 0-unstable-2026-07-14
Date: Sat, 04 Jul 2026 12:18:00 +0000
Message-ID: <538354.rc3523184189@nixpkgs.nixlore.dev>
In-Reply-To: <538354.patch.101865f667dd@nixpkgs.nixlore.dev>
References: <538354@nixpkgs.nixlore.dev> <538354.patch.101865f667dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538354#discussion_r3523184189
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stamp/package.nix b/pkgs/by-name/st/stamp/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    rev = "8943fe4588f83dc101351feb0269441b8fb0b4e4";
> +    hash = "sha256-s4c8ev25SQgOeZvpI+kjf5oPCcJkYDGssVT8ZjVfVkk=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace src/meson.build \
> +      --replace "dependency('gtk4')," "dependency('gtk4'),
> +    dependency('gio-unix-2.0'),"

```suggestion
      --replace-fail "dependency('gtk4')," "dependency('gtk4'), dependency('gio-unix-2.0'),"
```
