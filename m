From: "Luke Bailey" <baileylu@tcd.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos-render-docs: tag `literalExpression` code blocks with `nix` correctly
Date: Thu, 04 Dec 2025 17:08:44 +0000
Message-ID: <467878.patch.7c7abab0c482@nixpkgs.nixlore.dev>
In-Reply-To: <467878@nixpkgs.nixlore.dev>
References: <467878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467878/commits/7c7abab0c482a25e5edb4618602f6519b98f638e
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-render-docs/src/nixos_render_docs/options.py       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/options.py
index 75fbeadce1d0..9e337e6b1082 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/options.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/options.py
@@ -97,7 +97,7 @@ class BaseConverter(Converter[md.TR], Generic[md.TR]):
         if lit := option_is(option, key, 'literalMD'):
             return [ self._render(f"*{key.capitalize()}:*\n{lit['text']}") ]
         elif lit := option_is(option, key, 'literalExpression'):
-            code = md_make_code(lit['text'])
+            code = md_make_code(lit['text'], info="nix")
             return [ self._render(f"*{key.capitalize()}:*\n{code}") ]
         elif key in option:
             raise Exception(f"{key} has unrecognized type", option[key])
