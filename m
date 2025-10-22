From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msgpack-tools: Fix build
Date: Wed, 22 Oct 2025 18:18:52 +0000
Message-ID: <454597.rc2452960890@nixpkgs.nixlore.dev>
In-Reply-To: <454597.rc2452742610@nixpkgs.nixlore.dev>
References: <454597@nixpkgs.nixlore.dev> <454597.rc2452742610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454597#discussion_r2452960890
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msgpack-tools/package.nix b/pkgs/by-name/ms/msgpack-tools/package.nix
> @@ -1,51 +1,71 @@
> [...]
> -  mpack = fetchurl {
> -    url = "https://github.com/ludocode/mpack/archive/df17e83f0fa8571b9cd0d8ccf38144fa90e244d1.tar.gz";
> -    sha256 = "1br8g3rf86h8z8wbqkd50aq40953862lgn0xk7cy68m07fhqc3pg";
> -  };
> +  cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];
> +
> +  patches = [
> +    (substitute {

Thank you. I've changed it to use replaceVars.
