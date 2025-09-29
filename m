From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: reuse lib.normalizeHashes
Date: Mon, 29 Sep 2025 15:42:42 +0000
Message-ID: <444328.r3280548955@nixpkgs.nixlore.dev>
In-Reply-To: <444328@nixpkgs.nixlore.dev>
References: <444328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444328#pullrequestreview-3280548955
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- Calling with just `outputHash` has a worse error message:
  ```nix
  fetchurl {
    url = "<url>";
    outputHash = "0000000000000000000000000000000000000000000000000000";
  }
  ```
  Before:
  ```
  error: fetchurl was passed outputHash without outputHashAlgo: [
         "<url>"
       ]
  ```
  After:
  ```
  error: attribute 'outputHashAlgo' missing
  ```
- Only passing `outputHashAlgo` now doesn't work anymore and gives a confusing error message:
  ```nix
  fetchurl { url = "<url>"; outputHashAlgo = "sha256"; }
  ```
  Before:
  ```
  warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
  ```
  After:
  ```
  error: hash 'sha256' does not include a type, nor is the type otherwise known from context
  ```
I might try implementing this better myself in a bit.
