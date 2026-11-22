From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: enable wasm build support for `webUISupport`
Date: Sun, 22 Nov 2026 03:17:14 +0000
Message-ID: <591571.c7073441504@nixpkgs.nixlore.dev>
In-Reply-To: <591571@nixpkgs.nixlore.dev>
References: <591571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591571#issuecomment-7073441504
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another note on the current state of playground support- right now, generated playgrounds from `tree-sitter playground` won't work offline since they fetch `https://tree-sitter.github.io/web-tree-sitter.wasm` on load in the browser. I think we can avoid this by building the `web-tree-sitter` package from upstream and copying over the output web-tree-sitter.js/wasm files. [web-tree-sitter](https://github.com/tree-sitter/tree-sitter/tree/master/lib/binding_web) already has a https://github.com/tree-sitter/tree-sitter/blob/master/lib/binding_web/package.nix, which we could basically copy over into this package definition. Alternatively, `web-tree-sitter` could be its own standalone, top-level Nixpkgs package? Lmk what you think is the better option @amaanq?
