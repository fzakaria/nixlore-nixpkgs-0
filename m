From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] various: migrate packages to by-name
Date: Mon, 18 May 2026 00:28:39 +0000
Message-ID: <514031.r4306504899@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031#pullrequestreview-4306504899
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm not sure about this idiom:
```
# file: pkgs/by-name/package-tweak/package.nix
{
  package,
  ...
}@args: package.override ({
  tweak = true;
} // lib.removeAttrs args [ "package" ])
```

with the literal `...` in args. it throws away all the introspection data, so that `package-tweak.override.__functionArgs` shows only `{ package = false; }` whereas it would have previously listed all of the callargs which the underlying `package` takes. it likely has implications for `meta.position` and updateScripts as well that i haven't thought through.

exposing `package.passthru.tweak` and then declaring an alias of `package-tweak = package.tweak` seems more robust to me.

not versed enough here to either approve nor block this. if you struggle to find a merger though i'm happy to review/merge all the non-override changes if you were to split those out. this is kind of a lot for one PR.
