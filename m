From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worktrunk: 0.80.0 -> 0.81.0
Date: Mon, 02 Nov 2026 07:09:48 +0000
Message-ID: <581087.rc4439713252@nixpkgs.nixlore.dev>
In-Reply-To: <581087.patch.b653f420eccd@nixpkgs.nixlore.dev>
References: <581087@nixpkgs.nixlore.dev> <581087.patch.b653f420eccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581087#discussion_r4439713252
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worktrunk/package.nix b/pkgs/by-name/wo/worktrunk/package.nix

```suggestion
  env.VERGEN_IDEMPOTENT = "1";

  postPatch = lib.optionalString stdenv.hostPlatform.isDrawin ''
    substituteInPlace src/shell_exec.rs \
      --replace-fail '/usr/bin/python3' 'python3'
  ''
```


https://github.com/max-sixty/worktrunk/blob/57c882c363c7efe2daf200258426bdeaf64d8e86/src/shell_exec.rs#L2826

There's a macOS-only test that uses an absolute path to python3
