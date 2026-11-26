From: "BugsAplenty" <BugsAplenty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libserial: init at 1.0.0-unstable-2025-09-02
Date: Thu, 26 Nov 2026 03:19:00 +0000
Message-ID: <570031.rc4703512800@nixpkgs.nixlore.dev>
In-Reply-To: <570031.rc4585226064@nixpkgs.nixlore.dev>
References: <570031@nixpkgs.nixlore.dev> <570031.rc4585226064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570031#discussion_r4703512800
X-GitHub-Login: BugsAplenty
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

The roundtrip test is now built through libserial.pc. Would that be sufficient?
