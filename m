From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Tue, 09 Dec 2025 09:33:15 +0000
Message-ID: <432529.c3631237865@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#issuecomment-3631237865
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There may well be value in forcefully standardizing the solution by means of generic logic when it's shown to work well.
So taking a step back may be helpful indeed.

Regarding my suggestion, `instances` is not great.
Perhaps rename
`contracts.<type>.instances.<name>` to `contractTypes.<type>.contracts.<name>`

Un-nesting it might be nice, but I don't know if that's actually feasible without something like [`attrsWith` { `itemTypeFunction` }](https://github.com/NixOS/nixpkgs/issues/351888#issuecomment-2451859135)
- `contractTypes.<name>`
- `contracts.<type>.<name>`

(So don't do that or save it for a refactor when everything else works)
