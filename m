From: "Pheoxy" <Pheoxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_bcachefs-tools:_fs_usage/top_fail_with_=E2=80=9CInvalid_arg?= =?utf-8?q?ument=E2=80=9D?=
Date: Mon, 04 Aug 2025 17:08:08 +0000
Message-ID: <430637.c3151630501@nixpkgs.nixlore.dev>
In-Reply-To: <430637@nixpkgs.nixlore.dev>
References: <430637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430637#issuecomment-3151630501
X-GitHub-Login: Pheoxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have confirmed that for people using Linux kernel >= `6.16` insure to override to a higher `bcachefs-tools` >=`1.25.2` until 25.05 reaches same or higher version.

In my own case i created a `bcachefs-tools-override.nix` file and imported it as a overlay with:

```
nixpkgs.overlays = [
    (import ./overlays/bcachefs-tools-override.nix)
  ];
```

the contents of `bcachefs-tools-override.nix`:

```
final: prev:

let
  version = "1.25.2";
in
{
  bcachefs-tools = prev.bcachefs-tools.overrideAttrs (_: {
    inherit version;

    src = prev.fetchFromGitHub {
      owner = "koverstreet";
      repo = "bcachefs-tools";
      rev = "v${version}";
      hash = "sha256-4MscYFlUwGrFhjpQs1ifDMh5j+t9x7rokOtR2SmhCro=";
    };
  });
}
```
