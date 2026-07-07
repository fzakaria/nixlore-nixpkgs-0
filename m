From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: Use null for IMAGE_VERSION
Date: Tue, 07 Jul 2026 12:58:20 +0000
Message-ID: <539257.rc3536606470@nixpkgs.nixlore.dev>
In-Reply-To: <539257.patch.868dff10b16e@nixpkgs.nixlore.dev>
References: <539257@nixpkgs.nixlore.dev> <539257.patch.868dff10b16e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539257#discussion_r3536606470
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix

Re-posting https://github.com/NixOS/nixpkgs/pull/518546#discussion_r3536135314

---

Is there a reason not to do:

```suggestion
    lib.filterAttrs (_: v: v != null) {
```
or

```suggestion
    lib.filterAttrs (_: lib.isString) {
```

And then
```nix
IMAGE_VERSION = config.system.image.version;
```
?

That way if we want other attrs to be truely optional we can just define `null` instead of `""` and they'll be filtered out
