From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.http2-tls: fix build, unmark broken
Date: Thu, 11 Dec 2025 15:48:39 +0000
Message-ID: <467550.c3642557728@nixpkgs.nixlore.dev>
In-Reply-To: <467550@nixpkgs.nixlore.dev>
References: <467550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467550#issuecomment-3642557728
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval on staging, where we don't have `tls_2_1_12` any more. This blocks the merge queue.

```
       >        error: attribute 'tls_2_1_12' missing
       >        at /nix/store/jjbp52395174jdyfg65m1a52zvky0gvk-source/pkgs/development/haskell-modules/configuration-common.nix:3027:41:
       >          3026|       "haskellPackages.http2-tls: tls override can be removed"
       >          3027|       (super.http2-tls.override { tls = self.tls_2_1_12; });
       >              |                                         ^
       >          3028|
       >        Did you mean tls_2_1_13?
```

https://github.com/NixOS/nixpkgs/actions/runs/20138457339/job/57798494993
