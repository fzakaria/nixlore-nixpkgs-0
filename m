From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcl.tclRequiresCheckHook: make compatible with structuredAttrs
Date: Fri, 10 Apr 2026 20:17:05 +0000
Message-ID: <508285.c4226501959@nixpkgs.nixlore.dev>
In-Reply-To: <508285@nixpkgs.nixlore.dev>
References: <508285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508285#issuecomment-4226501959
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not very familiar with tcl, but if it's easy to read a json file without pulling in extra dependencies it might be better to read from $NIX_ATTRS_JSON_FILE if it exists so we can actually use the structured attributes

It's doable with a little trick involving sqlite, I just pushed a commit that implements this solution :)

> but I think the contents of tclRequiresCheck will generally be single string module names that don't need very careful treatment in terms of argument splitting etc?

Yes I don't think this is truly necessary. Module names can technically contain spaces and braces, but I don't think we'll ever see any like that. Feel free to remove the commit I pushed if you think it isn't worth the added complexity
