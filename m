From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luciole: init at 1.1.0
Date: Tue, 08 Dec 2026 19:59:10 +0000
Message-ID: <589626.rc4846871802@nixpkgs.nixlore.dev>
In-Reply-To: <589626.patch.466de99114a3@nixpkgs.nixlore.dev>
References: <589626@nixpkgs.nixlore.dev> <589626.patch.466de99114a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589626#discussion_r4846871802
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luciole/package.nix b/pkgs/by-name/lu/luciole/package.nix

```suggestion
  mesonFlags = [
    (lib.mesonBool "b_lto" false)
    (lib.mesonOption "tests" "disabled")
  ];
```
Explicitly disable LTO so we can get rid of env above, and explicitly disable tests. I said previously it could be removed, but then it compiles tests even though we don't run them, so explicitly disabling them saves quite a lot of build time.
