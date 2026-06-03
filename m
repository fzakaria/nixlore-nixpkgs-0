From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Wed, 03 Jun 2026 14:41:46 +0000
Message-ID: <442017.c4613562338@nixpkgs.nixlore.dev>
In-Reply-To: <442017@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#issuecomment-4613562338
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not entirely sure why you would like to mutate $NIX_ATTRS_JSON_FILE.

Because the way we implement structuredAttrs currently, we have two (three, if you count bash arrays separately from process environment) diverging sources of truth

On 3 June 2026 14:39:09 UTC, Yueh-Shun Li ***@***.***> wrote:
>@ShamrockLee commented on this pull request.
>
>
>
>> +    valCanonical="$(canonicalizeCMakeBool "$valIn")"
>+    if [[ "$valCanonical" == ON ]]; then
>+        echo 1
>+    fi
>+}
>+
>+testCMakeBool() {
>+    local valIn="$1"
>+    local valCanonical
>+    nop "${valCanonical=$(canonicalizeCMakeBool "$valIn")}" || exit 1
>+    if [[ "$valCanonical" != ON ]]; then
>+        false
>+    fi
>+}
>+
>+concatCMakeEntryFlagsTo() {
>
>I'm not entirely sure why you would like to mutate `$NIX_ATTRS_JSON_FILE`.
>
>For the use case of PR #519925, I also recommend looking at
>- PR #512469
>- The [`jo` utility](https://github.com/jpmens/jo)
>
