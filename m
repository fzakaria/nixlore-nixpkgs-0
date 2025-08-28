From: "AnthonyEnr1quez" <AnthonyEnr1quez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go 1.25: Build of software fails with linking issues on macOS 15.6
Date: Thu, 28 Aug 2025 02:52:02 +0000
Message-ID: <433688.c3231551949@nixpkgs.nixlore.dev>
In-Reply-To: <433688@nixpkgs.nixlore.dev>
References: <433688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433688#issuecomment-3231551949
X-GitHub-Login: AnthonyEnr1quez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was finally able to get this to work.

The main issue for me was running go build inside a nix devshell with the c compiler (`pkgs.mkShell`).

The default darwin sdk version is 11.3 ([ref](https://nixos.org/manual/nixpkgs/unstable/#sec-darwin-troubleshooting-darwin-defaults))

Based on the go library [commit](https://go-review.googlesource.com/c/go/+/654376) adding the dependency to `SecTrustCopyCertificateChain` for darwin, the minimum sdk version would be `apple-sdk_12`.

Adding the following to my shell definition did the trick.

```nix
pkgs.mkShell {
  buildInputs = [
    pkgs.apple-sdk_15
  ];
};
```
