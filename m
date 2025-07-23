From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Wed, 23 Jul 2025 22:46:38 +0000
Message-ID: <426828.c3110818085@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-3110818085
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Note that home-manager's `toKDL` is not included in the comparison: it is fundamentally incompatible with the schema that my serializer and this PR uses; it cannot actually represent all KDL documents, as it assumes nodes in a document have unique names and order doesn't matter (both of which don't hold for niri)
> 
> This is not accurate - it supports both duplicate nodes and control over ordering. I believe it can generically create any combination of KDL nodes.

Actually, yeah, you're right. I was totally spreading misinformation there, as i just read [the toplevel part](https://github.com/nix-community/home-manager/blob/3641df95becab34d2d7a221218091c2cea2d9c2e/modules/lib/generators.nix#L209) being `mapAttrsToList` and ignored the rest. Even though they support [arbitrary ordered children](https://github.com/nix-community/home-manager/blob/3641df95becab34d2d7a221218091c2cea2d9c2e/modules/lib/generators.nix#L124-L127).

Although i don't see that capability at the top-level? How would i represent niri's `output` option?

```kdl
output "DP-1" {
    mode "2560x1440"
}
output "HDMI-A-1" {
    mode "1920x1080"
}
```

In particular, `toKDL { output = { ... }; }` won't work as [that defines a single node with arbitrarily ordered children](https://github.com/nix-community/home-manager/blob/3641df95becab34d2d7a221218091c2cea2d9c2e/modules/lib/generators.nix#L116-L146), and `toKDL { output = [ ... ]; }` also doesn't seem to work, as [that defines a single node with children named `-`](https://github.com/nix-community/home-manager/blob/3641df95becab34d2d7a221218091c2cea2d9c2e/modules/lib/generators.nix#L157-L161) (which is part of [JSON-in-KDL](https://github.com/kdl-org/kdl/blob/main/JSON-IN-KDL.md)?? why is that under `toKDL`??)

So, if my understanding is correct, home-manager's `toKDL` supports arbitrarily ordered/duplicate nodes, but only in children, and assumes all *toplevel* nodes are uniquely named and unordered (which doesn't hold for niri's `output`, `workspace`, and `spawn-at-startup`)
