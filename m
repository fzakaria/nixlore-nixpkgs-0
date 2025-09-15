From: "chetgurevitch" <chetgurevitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_bcachefs-tools:_fs_usage/top_fail_with_=E2=80=9CInvalid_arg?= =?utf-8?q?ument=E2=80=9D?=
Date: Mon, 15 Sep 2025 01:03:08 +0000
Message-ID: <430637.c3290144772@nixpkgs.nixlore.dev>
In-Reply-To: <430637@nixpkgs.nixlore.dev>
References: <430637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430637#issuecomment-3290144772
X-GitHub-Login: chetgurevitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adjusted overlay which works with the newly released 1.31.0 bcachefs-tools. If anyone needs to update them in the future you can just update the version and blank out the hashes, then update them when it gives you values.

```
nixpkgs.overlays = [
  (final: prev: {
    bcachefs-tools = prev.bcachefs-tools.overrideAttrs (previousAttrs: rec {
      version = "1.31.0";

      src = prev.fetchFromGitHub {
        owner = "koverstreet";
        repo = "bcachefs-tools";
        rev = "v${version}";
        hash = "sha256-wYlfU4PTcVSPSHbIIDbl8pBOJsBAAl44XBapwFZ528U=";
      };

      cargoDeps = prev.rustPlatform.fetchCargoVendor {
        inherit src;
        hash = "sha256-ZCzw3cDpQ8fb2jLYdIWrmlNTPStikIs09jx6jzzC2vM=";
      };
    });
  })
];
```
