From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nginx: run tests per package
Date: Tue, 27 Oct 2026 21:20:49 +0000
Message-ID: <575962.c6453856216@nixpkgs.nixlore.dev>
In-Reply-To: <575962@nixpkgs.nixlore.dev>
References: <575962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575962#issuecomment-6453856216
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `curl.tests` eval. What is the new way to refer to this test?

```
$ nix build --no-link -f. curl.tests
error:
       … while evaluating the attribute 'nginx-http3'
         at pkgs/by-name/cu/curlMinimal/package.nix:305:9:
          304|         # nginx-http3 = useThisCurl nixosTests.nginx-http3;
          305|         nginx-http3 = nixosTests.nginx-http3;
             |         ^
          306|         pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;

       error: attribute 'nginx-http3' missing
       at pkgs/by-name/cu/curlMinimal/package.nix:305:23:
          304|         # nginx-http3 = useThisCurl nixosTests.nginx-http3;
          305|         nginx-http3 = nixosTests.nginx-http3;
             |                       ^
          306|         pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
```
