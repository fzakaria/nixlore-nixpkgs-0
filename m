From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3: Move hooks defenitions to python-packages.nix
Date: Thu, 28 May 2026 17:09:01 +0000
Message-ID: <525245.c4566465630@nixpkgs.nixlore.dev>
In-Reply-To: <525245@nixpkgs.nixlore.dev>
References: <525245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525245#issuecomment-4566465630
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How brilliant!

Eliminating the `keep` hack greatly facilitates Python hook testings. People can now plug the hook definition into the master branch without rebasing by inserting something like

```nix
final: previous:
{
  pytestCheckHook =
    final.callPackage
      nixpkgs-from-pr.legacyPackages.${builtins.currentSystem}.python3Packages.pytestCheckHook.override
      { };
}
```

on a non-staging branch, or even override the depending hook of a specific package:

```nix
final: previous:
{
  requests = previous.requests.override {
    pytestCheckHook =
      final.callPackage
        nixpkgs-from-pr.legacyPackages.${builtins.currentSystem}.python3Packages.pytestCheckHook.override
        { };
  };
}
```

Still, what is the difficulty that prevents current `hooks.nix` from being handled this way?

(Either way of package registration should eventually get assimilated by a dedicated by-name directory layout for `python3Packages`.)
