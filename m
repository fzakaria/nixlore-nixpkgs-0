From: "mooofin" <mooofin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc.cc: fails to build without NIX_ENFORCE_PURITY
Date: Sat, 15 Nov 2025 03:59:53 +0000
Message-ID: <460809.c3535631958@nixpkgs.nixlore.dev>
In-Reply-To: <460809@nixpkgs.nixlore.dev>
References: <460809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460809#issuecomment-3535631958
X-GitHub-Login: mooofin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry is this because the bootstrap compiler (xgcc) is supposed to use the previous stage's libc as its sysroot ?

If so in a flake , do 

```
gccFix = gcc.cc.overrideAttrs (super: {
  env.NIX_ENFORCE_PURITY = "0";
});

```
And run this ?
