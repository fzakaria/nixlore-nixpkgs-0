From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Sat, 20 Sep 2025 16:43:32 +0000
Message-ID: <444420.c3315096631@nixpkgs.nixlore.dev>
In-Reply-To: <444420@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#issuecomment-3315096631
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should make it so that only `with*` style flags are considered stable, everything else is fair game at being changed at any time, based on the derivations needs.

If this (or something like it; there are a lot of `enable*` and `*Support` parameters that express the same thing and should perhaps get the same treatment) becomes the documented standard, I would accept it as a compromise.

I would suggest the following, though:

```
{
   concrete-foo-123 ? null,  # the `? null` here is the new thing
   withFoo ? concrete-foo-123,
}:
# optionally assert that withFoo is not null, unless the derivation can build without a foo
...
```

The package shouldn't communicate that it has a dependency on `concrete-foo-123` when `withFoo` can be specified instead, for any infrastructure using function argument metadata to discover such things.
