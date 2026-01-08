From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: unify public attribute set and ast
Date: Thu, 08 Jan 2026 17:18:19 +0000
Message-ID: <478113.c3724876143@nixpkgs.nixlore.dev>
In-Reply-To: <478113@nixpkgs.nixlore.dev>
References: <478113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478113#issuecomment-3724876143
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought nixdoc suipported `unsafeGetAttrPos` to find attribute positions, or am I confused with another tool?

Unfortunately nixdoc only traverses the AST and ignores locs for deciding what nodes to collect.
If we want to support collecting positions from a `unsafeGetAttrPos` map. That can be done certainly.

I still think this is a nice change. 
Removing the `outer_types // outer_types.types` logic by a simple recursive attribute set. Also dropping `lib.types.types`. 

> This does make it impossible to have an internal helper function, which could be annoying.

We can define helpers in the `let in` binding. Thats a natural place to put private stuff, and we already use it.

Did i make anything public that wasnt before ? Or did you mean a helper function for `lib.types` as some self contained fixed-point?

We should probably do both changes? extend nixdoc, and simplify this file.
