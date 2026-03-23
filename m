From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.modules: default to `emptyValue`
Date: Mon, 23 Mar 2026 09:47:50 +0000
Message-ID: <500104.r3990516650@nixpkgs.nixlore.dev>
In-Reply-To: <500104@nixpkgs.nixlore.dev>
References: <500104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500104#pullrequestreview-3990516650
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If I understand @infinisil concerns in https://github.com/NixOS/nixpkgs/issues/161566 it could be that could change `isDefined` from `false` to now return `true`. Even though the value is not defined via `config` or `default` (the source of definitions). I have verified that this is not the case.

Before we merge this I'd request some tests:

- all types that define `emptyValue`
- at least one type that does not.
- An option with only emptyValue renders a default field in the output of `optionAttrSetToDocList`

Worth mentioning:

This PR breaks an invariant. `isDefined` <-> accessing `config.foo` (tightly coupled)
It should still be fine, `isDefined` would just guard in some cases, where `config.foo` has a value.
