From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 20.0.0 -> 22.0.0, python3Packages.pyarrow: 20.0.0 -> 22.0.0
Date: Mon, 17 Nov 2025 14:58:09 +0000
Message-ID: <426611.c3542306281@nixpkgs.nixlore.dev>
In-Reply-To: <426611@nixpkgs.nixlore.dev>
References: <426611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426611#issuecomment-3542306281
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The smoking gun:

```
❯ nix-shell -p python3.pkgs.tensorflow --run "python3 -c 'import google.protobuf; print(google.protobuf.__version__)'"
fetching path input 'path:/nix/store/g489k232fczc77km8m7wsdd97wxqdyd9-source'
6.32.1
```

And that is why reverting 1ab437d8561bec9706026be67612adebc5454290 makes it work again.

New rule: default system protobuf version needs to match tensorflow protobuf version
