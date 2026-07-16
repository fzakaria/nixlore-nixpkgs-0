From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woxi: init at 0.3.0
Date: Thu, 16 Jul 2026 21:26:58 +0000
Message-ID: <542702.rc3599034460@nixpkgs.nixlore.dev>
In-Reply-To: <542702.patch.0aaabe42e950@nixpkgs.nixlore.dev>
References: <542702@nixpkgs.nixlore.dev> <542702.patch.0aaabe42e950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542702#discussion_r3599034460
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woxi/package.nix b/pkgs/by-name/wo/woxi/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-PiG3CNa5fNXBxrM0mhFgR+4GBfpa5bSatBOSpSLFU6k=";
> +  };
> +
> +  cargoHash = "sha256-Bn1UcrmBeU0HGFSqGz8X1soE6Arz8VJNcl2uDi3Ef9s=";
> +
> +  # The test suite compares Woxi's output against the proprietary
> +  # `wolframscript` engine, which is unavailable in the sandbox.
> +  doCheck = false;

Do the tests need to be run at buildtime?  If not, you could add them with `passthru.tests` ([`pkgs.macaulay2`](https://github.com/NixOS/nixpkgs/blob/4b301a5e81b564ae8a3b03830cc799f4715065ad/pkgs/by-name/ma/macaulay2/package.nix#L244) uses this pattern as well).  I see that `pkgs.wolfram-engine` is in a highly irregular Nixpkgs situation, but this gives you (or anyone else) the option to run the tests if you want to put in the extra effort to install `pkgs.wolfram-engine` on your own time, provided you have the *exact* right derivation for it on your system already.  This might be more trouble than it's worth, but I wanted to throw it out there.
