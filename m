From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disktui: 1.2.0 -> 1.3.0
Date: Wed, 14 Jan 2026 07:20:45 +0000
Message-ID: <479475.c3748158329@nixpkgs.nixlore.dev>
In-Reply-To: <479475@nixpkgs.nixlore.dev>
References: <479475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479475#issuecomment-3748158329
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Need patching: https://github.com/Maciejonos/disktui/blob/91a05296036bba432f0b05306cc3c2f65128f63f/src/operations.rs#L25

It seems like a fallback in case the `diskutil-helper` executable isn't in the same directory as the main one, if I understood the code correctly, which shouldn't be an issue for us. I think it's probably fine to keep it like that, but if you want to patch, you could perhaps push the following to this PR since you have commit access:

```nix
  postPatch = ''
    substituteInPlace src/operations.rs \
      --replace-fail "/usr/bin/disktui-helper" "${placeholder "out"}/bin/disktui-helper"
  '';
```
