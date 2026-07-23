From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tabby-terminal: init at 1.0.238
Date: Thu, 23 Jul 2026 13:24:08 +0000
Message-ID: <544039.rc3638429038@nixpkgs.nixlore.dev>
In-Reply-To: <544039.patch.6745a8f4381a@nixpkgs.nixlore.dev>
References: <544039@nixpkgs.nixlore.dev> <544039.patch.6745a8f4381a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544039#discussion_r3638429038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +        throw "Unsupported platform: ${stdenv.hostPlatform.system}";
> +
> +    hash =
> +      if stdenv.hostPlatform.system == "x86_64-linux" then
> +        "sha256-ZDyUIADOS2vvfRX485ae7Q7fhtGG24vsDRRMnlAqnQk="
> +      else if stdenv.hostPlatform.system == "aarch64-linux" then
> +        "sha256-HjSW9oaFVI7Pb+dYX0Yd6wFQX9DkZ6nKic3KZ+6RSmQ="
> +      else

if else chains get quickly out of hand. Please use an attrset to select the correct url and hash at the same time.
