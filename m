From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: pin tensorflow to python313
Date: Fri, 17 Jul 2026 23:35:02 +0000
Message-ID: <543085.c5008526975@nixpkgs.nixlore.dev>
In-Reply-To: <543085@nixpkgs.nixlore.dev>
References: <543085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543085#issuecomment-5008526975
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone who wants to get unblocked until this lands in the release channels, apply the following overlay to your configuration:

```nix
(final: prev: {
  photoprism = prev.photoprism.override {
    callPackage =
      path: args:
      final.callPackage path (
        args
        // final.lib.optionalAttrs (final.lib.hasSuffix "backend.nix" path) {
          python3 = final.python313;
        }
      );
  };
})
```
