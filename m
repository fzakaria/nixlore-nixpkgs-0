From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv/check-meta: various performance cleanups
Date: Sun, 03 May 2026 12:16:16 +0000
Message-ID: <514492.rc3178095053@nixpkgs.nixlore.dev>
In-Reply-To: <514492.rc3178082315@nixpkgs.nixlore.dev>
References: <514492@nixpkgs.nixlore.dev> <514492.rc3178082315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514492#discussion_r3178095053
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -81,13 +81,17 @@ let
> [...]
> +    attrs:
>      attrs ? meta.license
>      && (
>        if isList attrs.meta.license then
>          any (l: elem l list) attrs.meta.license
>        else if attrs.meta.license ? "licenseType" then
> -        lib.licenses.containsLicenses list attrs.meta.license
> +        containsListLicenses attrs.meta.license

Pretty much just saves some function calls. `hasListedLicense` is called early with `allowlist` and `blocklist`, so caching the call means we're able to skip passing some params to `evaluateProperty` every single time within `containsLicenses`. Stats diff for this commit on `pkgs.hello`:
```json
{
  "attrset": {
    "lookups": "-0.3%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": null
  },
  "memory": {
    "envs": "-0.3%",
    "list": null,
    "sets": null,
    "symbols": "+0.01%",
    "values": false,
    "total": "-0.02%"
  },
  "speed": {
    "primops": null,
    "functionCalls": "-0.43%",
    "thunksMade": "-0.07%",
    "thunksAvoided": "-0.2%"
  }
}
```
