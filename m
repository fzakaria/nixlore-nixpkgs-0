From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nioxs-render-docs: generate page flushes periodically
Date: Sat, 09 May 2026 22:28:40 +0000
Message-ID: <518515.patch.764b9f0fc99a@nixpkgs.nixlore.dev>
In-Reply-To: <518515@nixpkgs.nixlore.dev>
References: <518515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518515/commits/764b9f0fc99a5aad4bfde02a3a7261d6056e773b
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-render-docs/src/nixos_render_docs/options.py    | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/options.py
index 9e337e6b1082..4d79ddfb8da4 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/options.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/options.py
@@ -268,6 +268,11 @@ class ManpageConverter(BaseConverter[OptionsManpageRenderer]):
                 r'''.ad l''',
                 r'''.\" enable line breaks after slashes''',
                 r'''.cflags 4 /''',
+                r'''.\" if rendering in continuous mode (default for man-db), flush pages periodically''',
+                r'''.if \\\\n[cR] \\{\\''',
+                r'''.wh 10000v an*real-bp''',
+                r'''.pl 10000v''',
+                r'''.\\}''',
                 r'''.SH "NAME"''',
                 self._render('{file}`configuration.nix` - NixOS system configuration specification'),
                 r'''.SH "DESCRIPTION"''',
