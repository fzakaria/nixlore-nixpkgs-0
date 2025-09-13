From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix gives "Response checksums mismatch" fetching from S3 due to aws-sdk-cpp bug
Date: Sat, 13 Sep 2025 21:27:08 +0000
Message-ID: <442740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442740
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix 2.30 with aws-sdk-cpp 1.11.612 is failing during a fetch from an S3 substituter with:
```
error: AWS error fetching 'nar/<hash>.nar.xz': Response checksums mismatch (request id: )
```
(But only for objects which used a multi-part upload, so not all objects).

* I've filed an upstream nix bug: https://github.com/NixOS/nix/issues/13984
* https://github.com/aws/aws-sdk-cpp/issues/3496#issuecomment-3127826824 is an aws-sdk-cpp upstream issue describing the problem.
* It reliably reproduces on 2.28 and 2.30 with https://github.com/NixOS/nixpkgs/commit/ca772963 and works as intended on https://github.com/NixOS/nixpkgs/commit/d74de548. This range contains https://github.com/NixOS/nixpkgs/commit/3897bcab633af39f7feacced5d75900ccecd98f4 which bumped aws-sdk-cpp, which suggests this commit was the breaking update.
* The issue is fixed in https://github.com/aws/aws-sdk-cpp/releases/tag/1.11.615.

I currently think the solution is to bump aws-sdk-cpp in nixpkgs to at least 1.11.615.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442740
