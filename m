From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: document systemd-nspawn test containers
Date: Thu, 15 Jan 2026 07:45:42 +0000
Message-ID: <479968.rc2693310137@nixpkgs.nixlore.dev>
In-Reply-To: <479968.rc2691114750@nixpkgs.nixlore.dev>
References: <479968@nixpkgs.nixlore.dev> <479968.rc2691114750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479968#discussion_r2693310137
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
> @@ -2047,8 +2093,8 @@
>    "test-opt-enableOCR": [
>      "index.html#test-opt-enableOCR"
>    ],
> -  "test-opt-extraBaseModules": [
> -    "index.html#test-opt-extraBaseModules"
> +  "test-opt-extraBaseNodeModules": [
> +    "index.html#test-opt-extraBaseNodeModules"

Please correct me if I'm wrong, but as I understand it, this will redirect links to the option `extraBaseNodeModules` to the docs for the option `extraBaseModules`.

However, the option has not just been renamed, but there are actually two distinct options, one applying to all machines, one only to the QEMU VM `nodes`. This change is backwards compatible, because anything people entered into `extraBaseModules` will still end up in all the configured `nodes`. Only if they used to put QEMU-specific stuff in there and then also introduce container machines to the same test, something might break.

https://github.com/user-attachments/assets/ea49dc52-73d4-4a35-9b88-2cee3ae8c965
