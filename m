From: "GnomedDev" <GnomedDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold-unwrapped: fix darwin install phase and tests
Date: Fri, 06 Nov 2026 23:51:17 +0000
Message-ID: <584202.c6698955123@nixpkgs.nixlore.dev>
In-Reply-To: <584202@nixpkgs.nixlore.dev>
References: <584202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584202#issuecomment-6698955123
X-GitHub-Login: GnomedDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azahi
```
❯ nix build github:azahi/nixpkgs?ref=mold-wrapper-so-darwin#mold-unwrapped.tests.run
error: Cannot build '/nix/store/xr7gm96k41mjqq2v9gdxbyikcy8f59sx-mold-run-test.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/89n8xg6iv9h0xvfqlfdj8qlxhfgi50f3-mold-run-test
       Last 1 log lines:
       > mold: fatal: -run is not supported on macOS
       For full logs, run:
         nix log /nix/store/xr7gm96k41mjqq2v9gdxbyikcy8f59sx-mold-run-test.drv
 ```
         
Seems to have built mold itself, but the test didn't run successfully.
