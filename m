From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a recursive attribute set tree flattening function
Date: Wed, 14 Jun 2023 17:29:33 +0000
Message-ID: <237776.c1591709661@nixpkgs.nixlore.dev>
In-Reply-To: <237776@nixpkgs.nixlore.dev>
References: <237776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237776#issuecomment-1591709661
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe we can start with `concatMapAttrsWith`, something like [this](https://github.com/nix-community/haumea/blob/7b93825345b989d70374f9ad6b24d1ed75dfba9c/src/transformers/__utils/concatMapAttrsWith.nix)

Is that `merge` function (used in the linked definition) a recursive merge? Recursive merging without a conditional for identifying leaves will construct the weirdest Frankenstein-esque values if used incorrectly by accident, or used "correctly" on user inputs that can't be validated, which in my opinion is sufficient reason to discourage its indirect use through functions such as the one proposed in this issue.

EDIT: :facepalm: skimmed over `merge` parameter declaration
