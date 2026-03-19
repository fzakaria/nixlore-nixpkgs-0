From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typescript-go: update buildGoModule from 125 to 126, 0-unstable-2026-02-11 -> 0-unstable-2026-03-19
Date: Thu, 19 Mar 2026 09:38:50 +0000
Message-ID: <501241.r3973895051@nixpkgs.nixlore.dev>
In-Reply-To: <501241@nixpkgs.nixlore.dev>
References: <501241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501241#pullrequestreview-3973895051
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your interest and for letting me know `pi-coding-agent` is now a dependent.
This PR is a duplicate of #490934, so I will close this one. Please review #490934 instead.
That PR includes the `buildGo${N}Module` version update and its automation.

Especially for maintainers like me who don't have merge bits, I think using `updateScript` is important.
Even if this approach is not acceptable, I want to get feedback first.
If needed, I will switch back to the non-versioned `buildGoModule` instead of `buildGo${N}Module`.
This might make backporting harder, but it reduces manual work for Go version alignment.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501241`
Commit: `9125043887d91e45d377124bd548f98bdc6851d8`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pi-coding-agent

  :white_check_mark: 1 package built:

- typescript-go

---

Error logs: `x86_64-linux`

pi-coding-agent
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
packages/tui/src/utils.ts:32:100 - error TS1501: This regular expression flag is only available when targeting &#x27;es2024&#x27; or later.

32 const zeroWidthRegex = /^(?:\p{Default_Ignorable_Code_Point}|\p{Control}|\p{Mark}|\p{Surrogate})+$/v;
                                                                                                      ~

packages/tui/src/utils.ts:33:113 - error TS1501: This regular expression flag is only available when targeting &#x27;es2024&#x27; or later.

33 const leadingNonPrintingRegex = /^[\p{Default_Ignorable_Code_Point}\p{Control}\p{Format}\p{Mark}\p{Surrogate}]+/v;
                                                                                                                   ~

packages/tui/src/utils.ts:34:40 - error TS1501: This regular expression flag is only available when targeting &#x27;es2024&#x27; or later.

34 const rgiEmojiRegex = /^\p{RGI_Emoji}$/v;
                                          ~

Found 3 errors in the same file, starting at: packages/tui/src/utils.ts:32
</pre>
