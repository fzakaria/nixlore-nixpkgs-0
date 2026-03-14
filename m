From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/ISSUE_TEMPLATE: use textarea for "Expected behaviour"
Date: Sat, 14 Mar 2026 21:43:38 +0000
Message-ID: <499677.c4061468860@nixpkgs.nixlore.dev>
In-Reply-To: <499677@nixpkgs.nixlore.dev>
References: <499677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499677#issuecomment-4061468860
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you point to a situation where this would be better as a textarea?

"Most of the time", I would think. `input` input barely fits a single sentence:

https://github.com/user-attachments/assets/c0eced2b-e8ad-4bd5-b7cd-7e249b023603

Making it so short leads to _excessively_ concise descriptions; of the 25 most recently updated currently-open issues (at time of writing), the following three have too-long expected behaviour sections to fit in the textbox:

- "Either the `fileSystems` option should directly make systemd mount units, or what I prefer is to allow the use of `systemd.mounts` for configuration of the file-systems"
- "I'd expect to be able import and use pysftp provided it's still present in nixpkgs (given that it's not been updated since 2016, maybe it's time to drop it?)"
- "Text sent to `/dev/console` reaches the build log. E.g. in the reproducer: `machine # HELLO /dev/console`"

but they all look ok to me. Meanwhile, some that are suitably short for the textbox but aren't really _useful_:

- "The DCL endpoint should work." (the obvious inversion of the title, "Unable to fetch vendor info from DCL due to TLS issue")
- "promtool should be built and placed under the bin directory" (the obvious inversion of the title, "promtool will not be built")
- "Sites are accessed" (the obvious inversion of the title, "cannot access stackage and other places due to missing TLS certificate")
- "~~GDM should not be drunk~~ I should be able to log into GNOME as usual." (the obvious inversion of the title, "gdm: unable to log in")
- "The UI being scaled correctly" (a restatement of the title, "UI scaling issue")
- "The service should not start until the device is available." (the obvious inversion of the title, "nixos/logkeys: Service starts before device file is created")
- "VPN connects and works" (the obvious inversion of the title, "amnezia-vpn: fails to connect")
- etc. etc. etc.

Using `input` also makes it nonobvious that Markdown will work, and means you can't e.g. provide expected output as a codeblock (which would probably have been useful in #499759).

If we want to reduce the number of textareas, has merging "Screenshots" and "Additional context" been considered?
