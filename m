From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] applyPatches: to extendMkDerivation, fix meta.position [v2]
Date: Mon, 16 Feb 2026 15:02:13 +0000
Message-ID: <489874.r3809104937@nixpkgs.nixlore.dev>
In-Reply-To: <489874@nixpkgs.nixlore.dev>
References: <489874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489874#pullrequestreview-3809104937
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a fixup commit (d845e9274c0a) addressing two issues I spotted:

**1. Misparenthesized `meta` line**

```nix
meta = lib.optionalAttrs (src ? meta) (removeAttrs finalAttrs.src.meta) [ "position" ];
```

This parses as `(lib.optionalAttrs (src ? meta) (removeAttrs finalAttrs.src.meta)) [ "position" ]`. When `src` doesn't have `meta` (e.g. `src` is a plain path), `lib.optionalAttrs false ...` returns `{}`, and then `{} [ "position" ]` tries to call an attrset as a function. Fixed to:

```nix
meta = lib.optionalAttrs (src ? meta) (removeAttrs finalAttrs.src.meta [ "position" ]);
```

**2. Name computation semantic change**

The `parseDrvName` logic changed the naming from `"foo-1.2.3-patched"` to `"foo-patched-1.2.3"`. This is a behavioral change from the previous `applyPatches` that would cause unnecessary rebuilds for anything depending on the derivation name. Restored the original `src.name + "-patched"` behavior.
