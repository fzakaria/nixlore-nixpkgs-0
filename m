From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Thu, 24 Jul 2025 19:38:08 +0000
Message-ID: <426828.c3114691222@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-3114691222
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we could either add support for `_children` as a direct attr in the `toKDL` toplevel argument, or we could allow `toKDL` to take a list in addition to an attrset and that would implicitly mean a list of ordered children. I'm not sure which one would be more ergonomic - probably the former? Or we could even do both. I'll send a PR to fix this up in home-manager.

Yeah, probably both. The "children" of a node should have *exactly the same schema* as the toplevel part.

> The way that I think about KDL is that it's more in the family of XML than it is in the family of JSON/YAML/etc.

[Yes](https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3090113652)

> It represents a more highly-structured document, and it doesn't just have data types that cleanly map to Nix's list/attrset/scalars.

I wouldn't say "more highly-structured", but it's *fundamentally differently structured*. The data types *do* map very cleanly to Nix (for instance, the scalars are one-to-one), it's just that the toplevel datatype is a list and *Nix's module system* sucks at dealing with complicated lists. XML and KDL have in common that they don't allow *nesting* attrsets: they are only part of a node's "properties", which contain leaf values, and not full nodes. They're not just prioritizing ordered lists, they *force you to use them*. It's not a *better* or *higher-level* structure, just a *different* one.

> The `builtins.toXML` generator, for instance, can't actually generate arbitrary XML documents. It generates a very strict structure that represents the passed Nix value and the Nix documentation recommends pairing it with XSLT to generate the final XML document.

Honestly, idk wtf `builtins.toXML` is useful for. Yeah, it converts a Nix value to "XML" but the XML is very Nix-specific. It's similar to "JSON-in-KDL" in purpose; the name is just Wrong on its own.

> The design principle here is that "normal" nodes (e.g. nodes that only have args, or only have a single arg even) can be handled with normal-looking attrsets in Nix, and you can sprinkle in `_children` when you need an escape hatch.

I agree that it *is* very nice to use attrsets for briefer configuration, but i've expressed that i think "it's an attrset unless you need an escape hatch" is *not the correct way to do that*. it doesn't let me do [things like this](https://github.com/sodiboo/system/blob/25859a4e39cf5162181891b12de9d40d60e5ba6b/personal/niri.mod.nix#L436)^1, and it's also misleading, because *that's not how KDL works*. At all. It's *useful* for several real-world apps and services, because at the end of the day [it's all deserialized to something like this](https://github.com/YaLTeR/niri/blob/fefc0bc0a71556eb75352e2b611e50eb5d3bf9c2/niri-config/src/lib.rs#L114-L127) (usually with a predictable schema in KDL), but it's *fundamentally not how KDL is structured* and i would really like if there is a "Correct" implementation of *the actual structure of KDL*. home-manager's `toKDL` can and should build a higher level interface than that; and eventually something Like That should be in nixpkgs too.

A more correct way to interact with *actually KDL-shaped configurations* is probably with something like [KDL schema](https://github.com/kdl-org/kdl/blob/85930fd8dd16fa0e136b28949a897da9c771f2cc/SCHEMA-SPEC.md) for validation/merging and [KDL query](https://github.com/kdl-org/kdl/blob/85930fd8dd16fa0e136b28949a897da9c771f2cc/QUERY-SPEC.md) for reading attributes.

^1 (note that my mapping here is also somewhat misleading, it doesn't easily expose ordering, although [here's my current workaround](https://github.com/sodiboo/niri-flake/blob/da95771a65821bc98118cf3478eb2fc6fbfe035a/docs.md#programsnirisettingsoutputsnamename); see intended usage [in this user's workspace configuration](https://pages.madhouse-project.org/algernon/telchar.org/gui_wayland_niri/#starting-up-a-niri-session))

> This is much more ergonomic than forcing everything to be a list at every level of the hierarchy, because then you lose a bunch of the benefits of the module system like automatic merging/overriding nested attrs

Yes. That's expected. [I've talked about this](https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3085258664). The point of splitting off this PR was to [specifically restrict that](https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3093213081). Notice how the type this PR exposes is `mergeUniqueOption`: it's *intentionally not mergeable at all* in order to signal to users that they can't expect a reliable merging/overriding behaviour. This isn't a problem for "leaf" apps/services like niri, which are very much "configured by the end user". It's only a huge issue for core services that should be configured by many other modules throughout nixpkgs or home-manager. I expect users of this KDL format to do [something like this](https://github.com/nix-community/home-manager/pull/7534/commits/e4d234b45101b0b90fae0224b40e0a6ac16ae2da) to allow *certain* options to be overridable by e.g. the rest of home-manager. But most parts of the config are *entirely specific to the user's system* and it doesn't matter if we have proper overrides. If they want to override individual options for specialisations, they should just [make their own options](https://github.com/sodiboo/system/blob/25859a4e39cf5162181891b12de9d40d60e5ba6b/personal/login.mod.nix#L20-L22). Better yet, [import something like `niri-flake`'s settings module, for everything to be Nix-idiomatic-like](https://github.com/sodiboo/system/blob/25859a4e39cf5162181891b12de9d40d60e5ba6b/personal/niri.mod.nix#L384-L469). Again, this is also the reason why i want to encourage *not* using the name `settings` for KDL-configured modules like this; it should be reserved, and usable by mappings like niri-flake (which are sufficiently complex that they probably don't belong inline in nixpkgs or home-manager, unless like, systemd one day decides to use KDL for everything)

> you have to make every caller aware of having to call a `node` constructor.

As long as we expose any general KDL configuration, callers must be aware of what KDL is, how nodes work, and what they can do with them. That named constructor is optional (you don't have to call it), but the fact that a node has attrs like `name` and `arguments` is something we *want* callers to be aware of. home-manager's `toKDL` also exposes the same complexity with its `_args`, `_props`, etc.
