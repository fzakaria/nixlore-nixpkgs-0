From: "kero0" <kero0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ariang
Date: Sat, 13 Jun 2026 02:06:06 +0000
Message-ID: <523144.c4697101591@nixpkgs.nixlore.dev>
In-Reply-To: <523144@nixpkgs.nixlore.dev>
References: <523144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523144#issuecomment-4697101591
X-GitHub-Login: kero0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a nodejs expert, but I've done a bit of reading the npm docs on the lockfile, and I think I can suggest 2 fixes if changing the entire lockfile is something that can't be done.

1. We could just set `nodejs = nodejs_22;`. Node 22 still supports this lockfile, but it's supposed to go EOL next year, so this isn't really a long term solution, but it's good enough that it's what I'm doing on my machine.
2. ```diff
    diff --git a/package-lock.json b/package-lock.json
    index 0d97b7e..e83a86a 100644
    --- a/package-lock.json
    +++ b/package-lock.json
    @@ -302,8 +302,9 @@
           "integrity": "sha512-ADfbqXLhwcaecAiWIaxpl8XWFJgWsrDl/ksSEkYm5dSoXHYlj3HKlAhPbjBv/foYS7pdI0apmSGHWrBPqdjF/g=="
         },
         "angular-input-dropdown": {
    -      "version": "git+https://github.com/mayswind/angular-input-dropdown.git#68670e39816698b3eb98c0e740a0efe77d5fbdd1",
    -      "from": "git+https://github.com/mayswind/angular-input-dropdown.git#68670e39816698b3eb98c0e740a0efe77d5fbdd1",
    +      "version": "1.1.2",
    +      "resolved": "git+ssh://git@github.com/mayswind/angular-input-dropdown.git#68670e39816698b3eb98c0e740a0efe77d5fbdd1",
    +      "integrity": "sha512-+e4fCFodTMMvyPVNILi4piiSnX/1HwsOUGFJJE6wNz7YMVtV3fDp7OPwdYP/entcUMDr5tu+Ll3OcUR+wk7YXQ==",
           "requires": {
             "angular": ">= 1.3.0"
           }
    ```
    This is enough to get `npm ci` to work with npm version 11.21.1 and node v24.15.0. The problem though is that [prefetch-npm-deps](https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/node/prefetch-npm-deps) doesn't support this so it would need to be changed. I'm not sure if this is actually something that it should support, since this is basically frankensteining part of the v1 lockfile to look like a v3 lockfile and the support for this in npm might be unintentional.
