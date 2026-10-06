From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fennel-ls: use Lua 5.5
Date: Tue, 06 Oct 2026 13:28:31 +0000
Message-ID: <570705.c6017319889@nixpkgs.nixlore.dev>
In-Reply-To: <570705@nixpkgs.nixlore.dev>
References: <570705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570705#issuecomment-6017319889
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, my description could have been clearer: it vendors Fennel 1.6.0, not Lua. Vendoring is unchanged; this PR switches the interpreter running the server from the existing default Lua to Lua 5.5.

The server also has a separate project `lua-version` setting. That still supports `"lua5.1"` and controls the built-in globals used for diagnostics and documentation; changing the server’s interpreter doesn’t change that setting or Neovim’s LuaJIT runtime.

All 109 upstream tests passed under Lua 5.5, including the diagnostic tests distinguishing Lua 5.1 from 5.2. I also tested the installed server through an LSP exchange. I haven’t specifically tested a complete Neovim plugin project with custom macros, though.
