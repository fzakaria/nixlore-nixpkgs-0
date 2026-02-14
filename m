From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `postgresql`: fix overrides being forgotten on `withPackages`
Date: Sat, 14 Feb 2026 20:59:07 +0000
Message-ID: <488692.c3902513725@nixpkgs.nixlore.dev>
In-Reply-To: <488692@nixpkgs.nixlore.dev>
References: <488692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488692#issuecomment-3902513725
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that a1c890271242fbeb9c81ebcee9d5cc87a01e56db cmake broke `krb5.tests` eval in `master` as:

```
nix-instantiate -A krb5.tests
error:
       … while evaluating the attribute 'postgresql'
         at pkgs/by-name/kr/krb5/package.nix:187:7:
          186|       openssh = openssh.override { withKerberos = true; };
          187|       postgresql = postgresql.override { gssSupport = true; };
             |       ^
          188|     };

       error: attribute 'override' missing
       at pkgs/by-name/kr/krb5/package.nix:187:20:
          186|       openssh = openssh.override { withKerberos = true; };
          187|       postgresql = postgresql.override { gssSupport = true; };
             |                    ^
          188|     };
```
