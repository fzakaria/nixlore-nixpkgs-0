From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libserial: init at 1.0.0-unstable-2025-09-02
Date: Mon, 16 Nov 2026 11:37:33 +0000
Message-ID: <570031.rc4585226064@nixpkgs.nixlore.dev>
In-Reply-To: <570031.patch.07018df306cd@nixpkgs.nixlore.dev>
References: <570031@nixpkgs.nixlore.dev> <570031.patch.07018df306cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570031#discussion_r4585226064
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

Also, FYI, more common issues that are worth testing are actually testing that pkg config files are generated with correct paths etc. Not something this test covers...
