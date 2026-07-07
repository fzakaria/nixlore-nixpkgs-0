From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: Use null for IMAGE_VERSION
Date: Tue, 07 Jul 2026 16:06:03 +0000
Message-ID: <539257.rc3537950030@nixpkgs.nixlore.dev>
In-Reply-To: <539257.rc3536606470@nixpkgs.nixlore.dev>
References: <539257@nixpkgs.nixlore.dev> <539257.rc3536606470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539257#discussion_r3537950030
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix

I *think* that

```nix
{
  ...
  ${if config.system.image.version != null then "IMAGE_VERSION" else null} = config.system.image.version;
}
```
should be faster, but idk how much it matters
