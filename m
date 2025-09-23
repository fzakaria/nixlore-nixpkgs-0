From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lely-core: init at 2.3.5
Date: Tue, 23 Sep 2025 11:49:12 +0000
Message-ID: <444393.rc2372045560@nixpkgs.nixlore.dev>
In-Reply-To: <444393.patch.d2d20b91c809@nixpkgs.nixlore.dev>
References: <444393@nixpkgs.nixlore.dev> <444393.patch.d2d20b91c809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444393#discussion_r2372045560
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lely-core/package.nix b/pkgs/by-name/le/lely-core/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  outputs = [
> +    "out"
> +    "dev"
> +    "lib"
> +  ];
> +
> +  meta = {
> +    description = "Lely core libraries";

Nitpick: according to https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes we should not start (or end) `meta.description` with the package name, among other things. And more generally, should avoid including the package name in the description.

I guess here, the package name is actually "lely-core", so we can get away with a technicality, but to comply with the spirit of that guidance we should aim to describe what the library actually does.

E.g. [CANOpen's FAQ](https://opensource.lely.com/canopen/faq/) says:

> A high-quality, feature-rich, open-source implementation of the [CANopen](https://en.wikipedia.org/wiki/CANopen) protocol, including several tools to help develop and debug CANopen applications. The project is actively developed, with over 250 commits in 2019 and over 500 commits in the first three quarters of 2020.

While the [lely-core repo](https://gitlab.com/lely_industries/lely-core) has a summary in its README:

> The Lely core libraries are a collection of C and C++ libraries and tools,
providing hih-performance I/O and sensor/actuator control for robotics and IoT
applications. The libraries are cross-platform and have few dependencies. They
can be even be used on bare-metal microcontrollers with as little as 32 kB RAM.
