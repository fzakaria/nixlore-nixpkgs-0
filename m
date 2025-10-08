From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: basedpyright
Date: Wed, 08 Oct 2025 13:23:25 +0000
Message-ID: <449891.c3381536437@nixpkgs.nixlore.dev>
In-Reply-To: <449891@nixpkgs.nixlore.dev>
References: <449891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449891#issuecomment-3381536437
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to look into this build failure and it appears to be Darwin-specific.

Testing on x86_64-linux (nixos-unstable c9b6fb798) shows basedpyright 1.31.5 builds successfully with all tests passing.

Looking at recent Hydra trunk builds, there seems to be a pattern:

**Linux builds pass:**
- x86_64-linux: https://hydra.nixos.org/build/308958307
- aarch64-linux: https://hydra.nixos.org/build/308958306

**Darwin builds fail:**
- x86_64-darwin: https://hydra.nixos.org/build/308958315
- aarch64-darwin: https://hydra.nixos.org/build/308958308

The error appears to be a keytar compilation issue that only occurs on macOS:
```
error: in-class initializer for static data member is not a constant expression
error: integer value -1 is outside the valid range of values [0, 15] for the enumeration type 'napi_typedarray_type'
```

This seems to be related to compiler differences between Linux and Darwin. The package likely needs a Darwin-specific fix - possibly updating keytar, removing it as a dependency, or applying a platform-specific patch.
