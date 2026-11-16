From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libserial: init at 1.0.0-unstable-2025-09-02
Date: Mon, 16 Nov 2026 11:36:40 +0000
Message-ID: <570031.rc4585218011@nixpkgs.nixlore.dev>
In-Reply-To: <570031.patch.07018df306cd@nixpkgs.nixlore.dev>
References: <570031@nixpkgs.nixlore.dev> <570031.patch.07018df306cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570031#discussion_r4585218011
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libserial/package.nix b/pkgs/by-name/li/libserial/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +          port.Read(got, 2, 1000);
> +          assert(got == "ok");
> +
> +          std::cout << "pty roundtrip OK" << std::endl;
> +          return 0;
> +      }
> +      EOF
> +      $CXX -std=c++14 test.cpp -lserial -o test

I'd write this file in a dedicated file in the repo. Or, you said you need this `libserial` as a dependency for another package you'd like to add. A better "is this package functional as a dependency" kind of test, would be to simply add a real world package that uses it. Then, `nixpkgs-review` reports of PRs that change `libserial` will report regressions in it.
