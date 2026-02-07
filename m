From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vk-bootstrap: 0.7 -> 1.4.335
Date: Sat, 07 Feb 2026 16:24:14 +0000
Message-ID: <487986.rc2777747039@nixpkgs.nixlore.dev>
In-Reply-To: <487986.patch.a456e4095d62@nixpkgs.nixlore.dev>
References: <487986@nixpkgs.nixlore.dev> <487986.patch.a456e4095d62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487986#discussion_r2777747039
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vk-bootstrap/package.nix b/pkgs/by-name/vk/vk-bootstrap/package.nix
> @@ -5,42 +5,38 @@
> [...]
> -    sed -i 's=Catch2==g' tests/CMakeLists.txt
> -  '';
> +  patches = [
> +    ./0001-disable-fetch-content.patch
> +    ./0002-fix-install-tests.patch
> +  ];
>  
>    nativeBuildInputs = [ cmake ];

```suggestion
  nativeBuildInputs = [ cmake ];
  
  checkInputs = [
    catch2_3
    glfw
  ];
```
