From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix `rec-set-dynamic-attrs`
Date: Mon, 12 Jan 2026 11:35:49 +0000
Message-ID: <479126.c3738128196@nixpkgs.nixlore.dev>
In-Reply-To: <479126@nixpkgs.nixlore.dev>
References: <479126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479126#issuecomment-3738128196
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivating incidents are https://github.com/NixOS/nix/issues/14642#issuecomment-3577290380  and https://github.com/NixOS/nix/issues/11268#issuecomment-2287015639

> The code that handles these syntax combinations is fairly complex and would probably need to be refactored in order to support this properly.
> Most of the complexity comes from the combinations with dynamic attributes (${name} = v;)

Unlike other deprecations currently being worked on, the subtle language semantics here are not as big of an issue for typical programmers, apart from them maybe running into an unintuitive "variable not defined" error. But as these issues show, the implementation is complex, heavy on maintenance and brittle, elevating a minor grammar regression into a major soundness issue.
