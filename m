From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.markdown: loosen lua dependency to allow 5.4
Date: Tue, 04 Aug 2026 19:16:48 +0000
Message-ID: <547964.c5183538392@nixpkgs.nixlore.dev>
In-Reply-To: <547964@nixpkgs.nixlore.dev>
References: <547964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547964#issuecomment-5183538392
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at [the `ldoc.markup` module](https://github.com/lunarmodules/ldoc/blob/3f7a87cb85b9759ad1f7ec630cce5e15f50be119/ldoc/markup.lua),

```lua
   markdown = function(format)
      local ok, markdown = pcall(require, 'markdown')
      if not ok then
         print('format: using built-in markdown')
         ok, markdown = pcall(require, 'ldoc.markdown')
      end
      return ok and markdown
   end,
```

It looks like it can already use the `cmark` package, but you have to use the `commonmark` formatter:

```lua
   commonmark = function(format)
     local ok, cmark = pcall(require, 'cmark')
     if ok then
       return function(text)
         local doc = cmark.parse_document(text, string.len(text), cmark.OPT_DEFAULT)
         return cmark.render_html(doc, cmark.OPT_DEFAULT)
       end
     end
   end
```

So I presume `cmark` isn't a drop-in replacement for `markdown`.


Based on the fact that `ldoc` has a `ldoc.markdown` fallback, removing the optional dependency would just be a matter of removing `markdown` from the rockspec dependencies and publishing a new release.

We could try to patch it in nixpkgs, but that could get ugly and would result is the package not being updated with the regular luaPackages updates.
In that case, I'd probably prefer just to loosen the dependency until we come up with a better solution (maybe with an evaluation warning for Lua 5.5?).
