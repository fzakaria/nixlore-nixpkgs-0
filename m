From: "shimeoki" <shimeoki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Fri, 18 Sep 2026 10:13:44 +0000
Message-ID: <426828.c5728557956@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-5728557956
X-GitHub-Login: shimeoki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-3109077638:

> So, it would perhaps be nice to encode the KDL version in the type somehow (maybe as part of the document definition?).

i skimmed through the discussion, but didn't see a reply to that. maybe i am blind.

as i understand, the context here is about the "type" in nix, and not the encoded kdl itself. but as mentioned later,

> Encoding the KDL version before the "writers" step does feel like it's basically ignoring the philosophy of KDL.

and i agree with that, because both kdl versions use the same data types and structures: v1/v2 only differ in the output kdl syntax. the nix code used for encoding the document is the same, so the type shouldn't be included except for the encoder (generator) to know how to write the document.

and for this scenario,

> Perhaps it would be better for specifically niri to have a `kdl-version` option (next to `config`), because it plans to behave "weirdly", and e.g. a very simple document which is valid in both (like `spawn-at-startup "hello"` with no other config) could potentially change meaning in niri after the v2 switch.

kdl specification already has a [directive for that](https://kdl.dev/spec/#name-compatibility): `/- kdl-version 2` (or `1`) at the start of the document. imo nix module shouldn't be responsible for the config version annotation and this should be dealt on the application level, because it is also possible to reject the configuration based on the other factors like the shape or values themselves.

`pkgs.formats.kdl` is already an attrset, so if it is desired, then another attribute like `annotate` can be introduced to include this directive at the start:

```nix
kdl = pkgs.formats.kdl { version = 2; annotate = true; };
# or name it 'marker' to comply with the spec wording,
# but 'annotate' is better imo. the only case i can think of
# where it's worse, it's because it can be confused with
# type annotations
```

however, implementation is better done as a wrapper program that is able to output this directive, because right now (if i am not wrong) just adding this dynamically to the output file/string is going to result in ifd.
