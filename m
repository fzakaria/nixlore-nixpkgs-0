From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: move scripts to separate output
Date: Wed, 03 Sep 2025 19:15:57 +0000
Message-ID: <431959.c3250468701@nixpkgs.nixlore.dev>
In-Reply-To: <431959@nixpkgs.nixlore.dev>
References: <431959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431959#issuecomment-3250468701
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke on aarch64-darwin.  (and probably also x86_64-darwin)
```
error: output '/nix/store/48vv4bgqrgc5l3gffv0v87kqdczlzhd7-e2fsprogs-1.47.3-bin' is not allowed to refer to the following paths:
         /nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3
```

/cc `staging-next` where this is a blocker now: https://github.com/NixOS/nixpkgs/pull/438642

EDIT: preliminary look suggests that there is no direct dependency between those two paths, i.e. there's only a transitive one (and I don't know how to find it well).
