From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a recursive attribute set tree flattening function
Date: Wed, 14 Jun 2023 17:47:05 +0000
Message-ID: <237776.c1591730746@nixpkgs.nixlore.dev>
In-Reply-To: <237776@nixpkgs.nixlore.dev>
References: <237776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237776#issuecomment-1591730746
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that `merge` function (used in the linked definition) a recursive merge?

It can be if you pass in a recursive merge function, is just a more generalized version of the `concatMapAttrs` in nixpkgs

`concatMapAttrsWith (x: y: x // y)` would be equivalent to `concatMapAttrs`, and `concatMapAttrsWith recursiveUpdate` would be recursive merge
