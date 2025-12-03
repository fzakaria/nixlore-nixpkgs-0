From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: migrate python3Packages with toPythonApplication to by-name
Date: Wed, 03 Dec 2025 19:40:01 +0000
Message-ID: <454559.c3608532502@nixpkgs.nixlore.dev>
In-Reply-To: <454559@nixpkgs.nixlore.dev>
References: <454559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454559#issuecomment-3608532502
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an idea: Maybe we should not allow overriding top level attributes that are simply `toPythonApplication` of `python3.pkgs.` attributes? This way we can force users to use in their overlays:

```
python3.pkgs.toPythonApplication (python3.pkgs.foo.override args)
```

Instead of trying to use `foo.override`. We can also make `python3.pkgs.toPythonApplication` change the `override` attribute of the derivation it returns, such that it'll `throw` an error message explaining this.
