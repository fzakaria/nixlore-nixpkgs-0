From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.cc-wrapper.supported: update list of aliases
Date: Tue, 09 Sep 2025 17:31:29 +0000
Message-ID: <441108.c3271666463@nixpkgs.nixlore.dev>
In-Reply-To: <441108@nixpkgs.nixlore.dev>
References: <441108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441108#issuecomment-3271666463
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With dummy derivation, I mean something like this:

```nix
{
  type = "derivation";
  drvPath = throw "foo has been removed because it was broken";
  meta.available = false;
  # this is checked by callPackage
  _alias = true;
}
```

We might not even need to replicate the throw in `_alias` - a boolean should be enough. The error message from `callPackage` would then just be "You are using an alias here, but you shouldn't be!".

(far in the future, if something like https://github.com/NixOS/nix/issues/8187 is ever implemented in Nix, we could throw the error on other attributes of that derivation, too - catching some cases of people trying to do `pkgs.foo.somePassthru`, for which they'd currently just get a "does not exist" error)

---

Edit: We'd also tack the `_alias = true` thing on rename-aliases, so that `callPackage` can also fail on these.
