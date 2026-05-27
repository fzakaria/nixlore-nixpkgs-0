From: "hclsys" <hclsys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix: bitlebee-plugins buildInputs
Date: Wed, 27 May 2026 09:06:50 +0000
Message-ID: <524735.c4553096000@nixpkgs.nixlore.dev>
In-Reply-To: <524735@nixpkgs.nixlore.dev>
References: <524735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524735#issuecomment-4553096000
X-GitHub-Login: hclsys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct fix. `plugins` is the function argument (a list — it's `inherit`'d into the builder env and iterated as `for plugin in $plugins`), so `buildInputs = [ bitlbee plugins ]` was building `[ bitlbee [p1 p2 …] ]`, i.e. the nested list the 26.05 deprecation warns about. `[ bitlbee ] ++ plugins` flattens it to `[ bitlbee p1 p2 … ]`, which is what `buildInputs` expects:

```
nix-instantiate --eval --expr 'let plugins = [ "a" "b" ]; bitlbee = "bb"; in [ bitlbee ] ++ plugins'
→ [ "bb" "a" "b" ]
```

Worth noting it's purely a `buildInputs` shape fix — `inherit plugins;` still passes the list through unchanged, so `$plugins` in the builder's `for plugin in $plugins` loop is unaffected and the symlink behavior is preserved. So it silences the deprecation without changing what gets built. LGTM.
