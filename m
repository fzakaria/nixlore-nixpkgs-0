From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cue: 0.13.2 -> 0.14.0
Date: Fri, 08 Aug 2025 02:02:11 +0000
Message-ID: <430141.c3166334661@nixpkgs.nixlore.dev>
In-Reply-To: <430141@nixpkgs.nixlore.dev>
References: <430141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430141#issuecomment-3166334661
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke everyone's boots (https://github.com/NixOS/nixpkgs/pull/431813). Shouldn't such an important package run the tests? (Or maybe more importantly, how did this pass release checks?)

As a simple proof:

```sh
$ nix-build -A tests.cue-validation                             
trace: evaluation warning: undeclared Nixpkgs option set: config.allowUnfreePredicate
these 3 derivations will be built:
  /nix/store/nk4kdflfl9mfdbdnjnqfiih7dkbx5djx-schema.cue.drv
  /nix/store/l7688bl9ki0x2d2yv5kjhkxrla8pywc2-validate-using-cue.drv
  /nix/store/h0d00zxrwykpn84xrf9fa8s3yj8nj9hf-cue-validation.drv
building '/nix/store/nk4kdflfl9mfdbdnjnqfiih7dkbx5djx-schema.cue.drv'...
building '/nix/store/l7688bl9ki0x2d2yv5kjhkxrla8pywc2-validate-using-cue.drv'...
building '/nix/store/h0d00zxrwykpn84xrf9fa8s3yj8nj9hf-cue-validation.drv'...
--strict is deprecated; use "jsonschema+strict:" as shown in "cue help filetypes"
error: builder for '/nix/store/h0d00zxrwykpn84xrf9fa8s3yj8nj9hf-cue-validation.drv' failed with exit code 1;
       last 1 log lines:
       > --strict is deprecated; use "jsonschema+strict:" as shown in "cue help filetypes"
       For full logs, run 'nix log /nix/store/h0d00zxrwykpn84xrf9fa8s3yj8nj9hf-cue-validation.drv'.
```

I've sent #431906 to fix this.
